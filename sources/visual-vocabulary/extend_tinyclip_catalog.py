"""Add subjects to AndroLink's TinyCLIP keyword catalog without changing the existing ones.

Only needs PyTorch and NumPy, with two files of the pinned TinyCLIP revision (see export_tinyclip.py):
model.safetensors, checked by SHA-256, and tokenizer.json. Neither file is distributed. Every vector already in the
catalog is computed again first: if one differs, nothing is written.
"""

from __future__ import annotations

import argparse
import base64
import hashlib
import json
import re
import struct
import unicodedata
from pathlib import Path

import numpy as np
import torch
from torch.nn import functional

MODEL_WEIGHTS_SHA256 = "9339ee3d736344d0ddcaa6c03edc9f89688f08caaea5401220885233da726fcc"
TOKENIZER_SHA256 = "b556ac8c99757ffb677208af34bc8c6721572114111a6e0aaf5fa69ff0b8d842"
MAXIMUM_CATALOG_BYTES = 5 * 1024 * 1024
MAXIMUM_CATEGORIES = 6_000
HEAD_SIZE = 64
USUAL_SUBJECTS = 80
# A word with a subject of its own leaves the usual subjects (« gare » was « train »), except for these second meanings.
KEPT_IN_USUAL_SUBJECTS = {"bar", "boot", "cuisine", "marche", "orange", "oranges", "pie", "rad", "vin", "wine"}


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load_weights(path: Path) -> dict[str, torch.Tensor]:
    data = path.read_bytes()
    (header_size,) = struct.unpack_from("<Q", data)
    header = json.loads(data[8:8 + header_size])
    weights = {}
    for name, value in header.items():
        if name.startswith("text_") and value["dtype"] == "F32":
            start, end = value["data_offsets"]
            array = np.frombuffer(data, np.float32, (end - start) // 4, 8 + header_size + start)
            weights[name] = torch.from_numpy(array.reshape(value["shape"]).copy())
    return weights


class Tokenizer:
    """The byte-level BPE of CLIP, as described by tokenizer.json."""

    def __init__(self, path: Path) -> None:
        model = json.loads(path.read_text(encoding="utf-8"))["model"]
        self.vocabulary = model["vocab"]
        merges = [tuple(merge.split(" ")) if isinstance(merge, str) else tuple(merge) for merge in model["merges"]]
        self.ranks = {merge: rank for rank, merge in enumerate(merges)}
        visible = [*range(33, 127), *range(161, 173), *range(174, 256)]
        self.bytes = {value: chr(value) for value in visible}
        for index, value in enumerate(value for value in range(256) if value not in self.bytes):
            self.bytes[value] = chr(256 + index)

    def encode(self, text: str) -> list[int]:
        text = re.sub(r"\s+", " ", unicodedata.normalize("NFC", text)).strip().lower()
        pieces = re.findall(r"'s|'t|'re|'ve|'m|'ll|'d|[^\W\d_]+|\d|(?:[^\s\w]|_)+", text)
        tokens = [self.vocabulary["<|startoftext|>"]]
        for piece in pieces:
            word = [self.bytes[value] for value in piece.encode("utf-8")]
            word[-1] += "</w>"
            while len(word) > 1:
                pair = min(zip(word, word[1:]), key=lambda value: self.ranks.get(value, float("inf")))
                if pair not in self.ranks:
                    break
                merged, index = [], 0
                while index < len(word):
                    if tuple(word[index:index + 2]) == pair:
                        merged.append(word[index] + word[index + 1])
                        index += 2
                    else:
                        merged.append(word[index])
                        index += 1
                word = merged
            tokens += [self.vocabulary[part] for part in word]
        return [*tokens[:76], self.vocabulary["<|endoftext|>"]]


def encode_text(weights: dict[str, torch.Tensor], tokens: list[int]) -> np.ndarray:
    def layer(name: str, value: torch.Tensor) -> torch.Tensor:
        return functional.linear(value, weights[f"text_model.{name}.weight"], weights[f"text_model.{name}.bias"])

    def norm(name: str, value: torch.Tensor) -> torch.Tensor:
        return functional.layer_norm(
            value, value.shape[-1:], weights[f"text_model.{name}.weight"], weights[f"text_model.{name}.bias"], 1e-5)

    count = len(tokens)
    hidden = weights["text_model.embeddings.token_embedding.weight"][tokens] \
        + weights["text_model.embeddings.position_embedding.weight"][:count]
    depth = 0
    while f"text_model.encoder.layers.{depth}.layer_norm1.weight" in weights:
        prefix = f"encoder.layers.{depth}"
        value = norm(f"{prefix}.layer_norm1", hidden)
        query, key, content = (
            layer(f"{prefix}.self_attn.{name}_proj", value).view(count, -1, HEAD_SIZE).transpose(0, 1)
            for name in ("q", "k", "v"))
        attention = functional.scaled_dot_product_attention(query, key, content, is_causal=True)
        hidden = hidden + layer(f"{prefix}.self_attn.out_proj", attention.transpose(0, 1).reshape(count, -1))
        value = layer(f"{prefix}.mlp.fc1", norm(f"{prefix}.layer_norm2", hidden))
        hidden = hidden + layer(f"{prefix}.mlp.fc2", ACTIVATION(value))
        depth += 1
    features = weights["text_projection.weight"] @ norm("final_layer_norm", hidden)[-1]
    return (features / torch.linalg.vector_norm(features).clamp_min(1e-12)).numpy()


ACTIVATION = functional.gelu


def quantize(vector: np.ndarray) -> tuple[float, np.ndarray]:
    maximum = float(np.max(np.abs(vector)))
    scale = maximum / 127.0 if maximum > 0 else 1.0
    return scale, np.clip(np.rint(vector / scale), -127, 127).astype(np.int8)


def load_subjects(path: Path) -> list[tuple[str, list[str]]]:
    """Lines « label|French words|English words|German words|Spanish words »; « # » starts a comment."""
    subjects = []
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        label, french, english, _, _ = line.split("|")
        # German and Spanish words belong to IntelligentSearchTerms.json, which keeps the languages apart.
        words = [word.strip() for word in f"{french},{english}".split(",") if word.strip()]
        subjects.append((label.strip(), list(dict.fromkeys(words))))
    return subjects


def plain(word: str) -> str:
    letters = unicodedata.normalize("NFD", word.lower())
    return re.sub(r"[\W_]+", " ", "".join(letter for letter in letters if unicodedata.category(letter) != "Mn")).strip()


def singular(word: str) -> str:
    return plain(word).removesuffix("s")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--model", type=Path, required=True, help="folder of model.safetensors and tokenizer.json")
    parser.add_argument("--catalog", type=Path, required=True)
    parser.add_argument("--subjects", type=Path, required=True)
    parser.add_argument("--write", action="store_true", help="write the catalog; without it, only check")
    args = parser.parse_args()
    if sha256(args.model / "model.safetensors") != MODEL_WEIGHTS_SHA256:
        raise RuntimeError("Unexpected model weights")
    if sha256(args.model / "tokenizer.json") != TOKENIZER_SHA256:
        raise RuntimeError("Unexpected tokenizer")
    weights = load_weights(args.model / "model.safetensors")
    tokenizer = Tokenizer(args.model / "tokenizer.json")

    def compute(category: str) -> tuple[float, np.ndarray]:
        with torch.inference_mode():
            return quantize(encode_text(weights, tokenizer.encode(f"a photo of {category}")))

    document = json.loads(args.catalog.read_text(encoding="utf-8"))
    subjects = load_subjects(args.subjects)
    added = {label.lower() for label, _ in subjects}
    if len(added) != len(subjects):
        raise RuntimeError("A subject is listed twice")
    existing = [entry for entry in document["entries"] if entry["category"].lower() not in added]
    largest_gap, largest_scale_gap, different = 0, 0.0, []
    for entry in existing:
        scale, values = compute(entry["category"])
        stored = np.frombuffer(base64.b64decode(entry["quantizedEmbedding"]), np.int8)
        gap = int(np.abs(values.astype(int) - stored).max())
        scale_gap = abs(scale / entry["quantizationScale"] - 1)
        largest_gap, largest_scale_gap = max(largest_gap, gap), max(largest_scale_gap, scale_gap)
        # The last bits of a float depend on the PyTorch version: a value may round to its neighbour.
        if gap > 1 or scale_gap > 1e-5:
            different.append(entry["category"])
    print(f"existing: {len(existing)}, different: {len(different)} {different[:20]}, "
          f"largest gap: {largest_gap}/127, largest scale gap: {largest_scale_gap:.1e}")
    if different:
        raise RuntimeError("The existing vectors are not reproduced: nothing is written")

    moved = {singular(word) for _, words in subjects for word in words} - {singular(word) for word in KEPT_IN_USUAL_SUBJECTS}
    for entry in existing[:USUAL_SUBJECTS]:
        if entry["category"] != "pink":
            entry["terms"] = [word for word in entry["terms"] if singular(word) not in moved] or entry["terms"]
    entries = list(existing)
    for label, words in subjects:
        scale, values = compute(label)
        entries.append({
            "category": label,
            "terms": words,
            "quantizationScale": scale,
            "quantizedEmbedding": base64.b64encode(values.tobytes()).decode("ascii"),
        })
    content = json.dumps({**document, "entries": entries}, ensure_ascii=False, separators=(",", ":")).encode("utf-8")
    if len(entries) > MAXIMUM_CATEGORIES or len(content) > MAXIMUM_CATALOG_BYTES:
        raise RuntimeError("The catalog is too large")
    print(f"categories: {len(entries)}, bytes: {len(content)}, sha256: {hashlib.sha256(content).hexdigest()}")
    if args.write:
        args.catalog.write_bytes(content)


if __name__ == "__main__":
    main()
