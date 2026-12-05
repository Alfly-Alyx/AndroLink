"""Build AndroLink's bounded French visual vocabulary from pinned WordNet data."""

from __future__ import annotations

import argparse
import ast
import bz2
import hashlib
import json
import re
import tarfile
import unicodedata
import xml.etree.ElementTree as ET
from collections import defaultdict, deque
from pathlib import Path


WOLF_URL = "https://almanach.inria.fr/software_and_resources/downloads/wolf-1.0b4.xml.bz2"
OMW_EN_URL = "https://github.com/omwn/omw-data/releases/download/v2.0/omw-en-2.0.tar.xz"
WOLF_LICENSE = "CeCILL-C 1.0"
WOLF_SHA256 = "8bd865af4553dd8b72e253d550b38b067f05e6dd41e33d222828f32f2f11957d"
OMW_EN_SHA256 = "0e09dfb7f096bc3f10b9de68ffecf13839fa22ae46fd9b227cec890d204ca1dc"
PHYSICAL_ENTITY_SYNSET = "00001930-n"
VISUAL_LEXFILES = {
    "noun.animal",
    "noun.artifact",
    "noun.body",
    "noun.food",
    "noun.location",
    "noun.object",
    "noun.person",
    "noun.plant",
    "noun.shape",
    "noun.substance",
    "noun.Tops",
}


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def normalize(value: str) -> str:
    decomposed = unicodedata.normalize("NFD", value.strip().lower())
    result: list[str] = []
    previous_space = False
    for character in decomposed:
        if unicodedata.category(character) == "Mn":
            continue
        if character.isalnum():
            result.append(character)
            previous_space = False
        elif result and not previous_space:
            result.append(" ")
            previous_space = True
    return "".join(result).strip()


def load_manual_terms(exporter: Path) -> set[str]:
    module = ast.parse(exporter.read_text(encoding="utf-8"), filename=str(exporter))
    for node in module.body:
        if isinstance(node, ast.Assign) and any(
                isinstance(target, ast.Name) and target.id == "CATEGORIES" for target in node.targets):
            categories = ast.literal_eval(node.value)
            return {
                normalized
                for _, terms in categories
                for term in terms
                if (normalized := normalize(term))
            }
    raise RuntimeError("CATEGORIES was not found in the TinyCLIP exporter")


def load_english_wordnet(path: Path) -> tuple[dict[str, list[tuple[int, str]]], set[str]]:
    with tarfile.open(path, "r:xz") as archive:
        members = [member for member in archive.getmembers() if member.name.endswith("/omw-en.xml")]
        if len(members) != 1:
            raise RuntimeError("The pinned English WordNet archive is invalid")
        source = archive.extractfile(members[0])
        if source is None:
            raise RuntimeError("The pinned English WordNet XML is unavailable")
        root = ET.parse(source).getroot()

    labels: dict[str, list[tuple[int, str]]] = defaultdict(list)
    for entry in root.iter("LexicalEntry"):
        lemma = entry.find("Lemma")
        if lemma is None or lemma.get("partOfSpeech") != "n":
            continue
        text = lemma.get("writtenForm", "").replace("_", " ").strip()
        for sense in entry.findall("Sense"):
            synset = sense.get("synset", "").removeprefix("omw-en-")
            if synset.endswith("-n") and text:
                labels[synset].append((int(sense.get("n", "999")), text))

    children: dict[str, set[str]] = defaultdict(set)
    lexfiles: dict[str, str] = {}
    for synset in root.iter("Synset"):
        identifier = synset.get("id", "").removeprefix("omw-en-")
        if not identifier.endswith("-n"):
            continue
        lexfiles[identifier] = synset.get("lexfile", "")
        for relation in synset.findall("SynsetRelation"):
            if relation.get("relType") == "hypernym":
                parent = relation.get("target", "").removeprefix("omw-en-")
                children[parent].add(identifier)

    physical = {PHYSICAL_ENTITY_SYNSET}
    queue = deque(physical)
    while queue:
        for child in sorted(children[queue.popleft()]):
            if child not in physical:
                physical.add(child)
                queue.append(child)
    return labels, {
        identifier for identifier in physical
        if lexfiles.get(identifier) in VISUAL_LEXFILES
    }


def load_ranked_french_terms(
        path: Path,
        english_labels: dict[str, list[tuple[int, str]]],
        physical_synsets: set[str],
        excluded: set[str]) -> list[tuple[str, str, str]]:
    with bz2.open(path, "rb") as source:
        root = ET.parse(source).getroot()

    senses_by_term: dict[str, list[tuple[int, str, str]]] = defaultdict(list)
    allowed = re.compile(r"[A-Za-zÀ-ÖØ-öø-ÿŒœÆæ'’ -]+")
    for synset in root.findall("SYNSET"):
        identifier = synset.findtext("ID", "").removeprefix("eng-30-")
        if identifier not in physical_synsets or identifier not in english_labels:
            continue
        for literal in synset.findall("./SYNONYM/LITERAL"):
            term = (literal.text or "").strip()
            normalized = normalize(term)
            if (not normalized or normalized in excluded or normalized == "empty"
                    or len(normalized) < 2 or len(normalized) > 48
                    or len(normalized.split()) > 4 or any(character.isdigit() for character in normalized)
                    or allowed.fullmatch(term) is None):
                continue
            note = literal.get("lnote", "")
            manually_validated = int("ManVal" in note or "ManAdd" in note)
            senses_by_term[normalized].append((manually_validated, identifier, term))

    ranked: list[tuple[int, int, int, str, str, str]] = []
    for normalized, senses in senses_by_term.items():
        senses.sort(key=lambda value: (
            value[0],
            -min(rank for rank, _ in english_labels[value[1]]),
            len(english_labels[value[1]]),
            value[1],
        ), reverse=True)
        manually_validated, synset, term = senses[0]
        ranked.append((
            manually_validated,
            min(len(senses), 8),
            -len(normalized),
            normalized,
            synset,
            term,
        ))
    ranked.sort(reverse=True)
    return [(normalized, synset, term) for _, _, _, normalized, synset, term in ranked]


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--wolf", type=Path, required=True)
    parser.add_argument("--english-wordnet", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--target-terms", type=int, default=7000)
    args = parser.parse_args()
    if args.target_terms < 7000 or args.target_terms > 9000:
        raise RuntimeError("The visual vocabulary target must stay between 7000 and 9000 terms")
    actual_wolf_hash = sha256(args.wolf)
    actual_english_hash = sha256(args.english_wordnet)
    if actual_wolf_hash != WOLF_SHA256 or actual_english_hash != OMW_EN_SHA256:
        raise RuntimeError("The pinned WordNet sources failed their SHA-256 validation")

    exporter = Path(__file__).with_name("export_tinyclip.py")
    manual_terms = load_manual_terms(exporter)
    english_labels, physical_synsets = load_english_wordnet(args.english_wordnet)
    ranked = load_ranked_french_terms(args.wolf, english_labels, physical_synsets, manual_terms)
    required = args.target_terms - len(manual_terms)
    if len(ranked) < required:
        raise RuntimeError("The pinned French WordNet does not provide enough visual terms")

    grouped: dict[str, list[str]] = defaultdict(list)
    selected_normalized = set(manual_terms)
    for normalized, synset, term in ranked:
        if len(selected_normalized) >= args.target_terms:
            break
        if normalized in selected_normalized:
            continue
        grouped[synset].append(term)
        selected_normalized.add(normalized)
    if len(selected_normalized) != args.target_terms:
        raise RuntimeError("The requested vocabulary size could not be reached exactly")

    entries = []
    for synset in sorted(grouped):
        labels = sorted(english_labels[synset], key=lambda value: (value[0], value[1].casefold()))
        entries.append({
            "sourceSynset": f"eng-30-{synset}",
            "category": labels[0][1],
            "terms": sorted(grouped[synset], key=lambda value: normalize(value)),
        })

    document = {
        "schemaVersion": 1,
        "source": "WOLF 1.0b4 aligned with Open Multilingual WordNet English 2.0",
        "sourceUrls": [WOLF_URL, OMW_EN_URL],
        "sourceSha256": {
            "wolf": actual_wolf_hash,
            "englishWordnet": actual_english_hash,
        },
        "license": WOLF_LICENSE,
        "englishWordnetLicense": "Princeton WordNet 3.0 License",
        "targetDistinctTermsIncludingManualCatalog": args.target_terms,
        "generatedDistinctTerms": len(selected_normalized - manual_terms),
        "entries": entries,
    }
    args.output.write_text(
        json.dumps(document, ensure_ascii=False, separators=(",", ":")),
        encoding="utf-8")
    print(json.dumps({
        "output": str(args.output),
        "bytes": args.output.stat().st_size,
        "manualTerms": len(manual_terms),
        "generatedTerms": len(selected_normalized - manual_terms),
        "totalTerms": len(selected_normalized),
        "generatedCategories": len(entries),
        "sha256": sha256(args.output),
    }, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
