"""Reproducibly export AndroLink's pinned TinyCLIP image encoder and keyword catalog."""

from __future__ import annotations

import argparse
import base64
import hashlib
import json
from pathlib import Path

import numpy as np
import torch
from huggingface_hub import hf_hub_download
from transformers import AutoTokenizer, CLIPModel


MODEL_ID = "wkcn/TinyCLIP-ViT-8M-16-Text-3M-YFCC15M"
MODEL_REVISION = "78ba87575a35049b13759cca5756ca2c7683daa9"
MODEL_WEIGHTS_SHA256 = "9339ee3d736344d0ddcaa6c03edc9f89688f08caaea5401220885233da726fcc"
MODEL_EXPORT_ID = "tinyclip-vit-8m-16-text-3m-yfcc15m-androlink-v1"
EXTENDED_VOCABULARY_PATH = Path(__file__).with_name("wolf-visual-vocabulary-fr-v1.json")
MAXIMUM_CATALOG_BYTES = 5 * 1024 * 1024


CATEGORIES = [
    ("person", ["personne", "personnes", "gens", "homme", "femme", "enfant", "bébé", "portrait", "selfie", "visage", "people", "man", "woman", "child", "baby", "face"]),
    ("family", ["famille", "parents", "family"]),
    ("friends", ["amis", "amies", "groupe", "friends", "group"]),
    ("dog", ["chien", "chiens", "chiot", "dog", "dogs", "puppy"]),
    ("cat", ["chat", "chats", "chaton", "cat", "cats", "kitten"]),
    ("bird", ["oiseau", "oiseaux", "bird", "birds"]),
    ("horse", ["cheval", "chevaux", "horse", "horses"]),
    ("animal", ["animal", "animaux", "animal", "animals"]),
    ("flower", ["fleur", "fleurs", "flower", "flowers"]),
    ("tree", ["arbre", "arbres", "tree", "trees"]),
    ("forest", ["forêt", "foret", "bois", "forest", "woods"]),
    ("garden", ["jardin", "jardins", "garden", "gardens"]),
    ("beach", ["plage", "plages", "sable", "beach", "sand"]),
    ("sea", ["mer", "océan", "ocean", "sea"]),
    ("lake", ["lac", "lacs", "lake", "lakes"]),
    ("river", ["rivière", "riviere", "fleuve", "river"]),
    ("mountain", ["montagne", "montagnes", "sommet", "mountain", "mountains", "summit"]),
    ("snow", ["neige", "enneigé", "snow", "snowy"]),
    ("sunset", ["coucher de soleil", "crépuscule", "sunset", "dusk"]),
    ("sky", ["ciel", "nuage", "nuages", "sky", "cloud", "clouds"]),
    ("city", ["ville", "urbain", "rue", "city", "urban", "street"]),
    ("building", ["bâtiment", "batiment", "immeuble", "architecture", "building"]),
    ("house", ["maison", "domicile", "house", "home"]),
    ("monument", ["monument", "statue", "landmark"]),
    ("church", ["église", "eglise", "cathédrale", "cathedrale", "church", "cathedral"]),
    ("car", ["voiture", "automobile", "auto", "car"]),
    ("motorcycle", ["moto", "motocyclette", "motorcycle", "motorbike"]),
    ("bicycle", ["vélo", "velo", "bicyclette", "bike", "bicycle"]),
    ("train", ["train", "gare", "railway"]),
    ("airplane", ["avion", "aéroport", "aeroport", "airplane", "airport"]),
    ("boat", ["bateau", "navire", "boat", "ship"]),
    ("food", ["nourriture", "repas", "plat", "cuisine", "food", "meal", "dish"]),
    ("restaurant", ["restaurant", "café", "cafe"]),
    ("cake", ["gâteau", "gateau", "dessert", "cake"]),
    ("fruit", ["fruit", "fruits"]),
    ("drink", ["boisson", "verre", "cocktail", "drink"]),
    ("coffee", ["café", "cafe", "coffee"]),
    ("birthday", ["anniversaire", "birthday"]),
    ("wedding", ["mariage", "mariée", "mariee", "wedding", "bride"]),
    ("party", ["fête", "fete", "soirée", "soiree", "party"]),
    ("concert", ["concert", "scène", "scene", "stage"]),
    ("guitar", ["guitare", "guitares", "instrument à cordes", "instrument a cordes", "guitar", "guitars", "string instrument"]),
    ("electric guitar", ["guitare électrique", "guitare electrique", "electric guitar"]),
    ("electrical wiring", ["électrique", "electrique", "fil électrique", "fil electrique", "fils électriques", "fils electriques", "câble électrique", "cable electrique", "câbles électriques", "cables electriques", "installation électrique", "installation electrique", "câblage", "cablage", "wiring", "electrical wire", "electrical wires", "electrical cable", "electrical cables"]),
    ("human head", ["tête", "tete", "têtes", "tetes", "crâne", "crane", "crânes", "cranes", "cuir chevelu", "head", "skull", "scalp"]),
    ("bed", ["lit", "lits", "literie", "matelas", "matelas de lit", "sommier", "couchage", "bed", "beds", "mattress"]),
    ("mosquito net", ["moustiquaire", "moustiquaires", "filet anti moustiques", "filet antimoustiques", "voile moustiquaire", "mosquito net", "mosquito nets"]),
    ("sport", ["sport", "sports"]),
    ("football", ["football", "foot", "soccer"]),
    ("tennis", ["tennis"]),
    ("swimming", ["natation", "piscine", "swimming", "pool"]),
    ("hiking", ["randonnée", "randonnee", "marche", "hiking"]),
    ("camping", ["camping", "tente", "tent"]),
    ("travel", ["voyage", "vacances", "tourisme", "travel", "holiday", "vacation"]),
    ("office", ["bureau", "travail", "office", "work"]),
    ("computer", ["ordinateur", "écran", "ecran", "computer", "screen"]),
    ("book", ["livre", "livres", "lecture", "book", "books", "reading"]),
    ("document", ["document", "papier", "texte", "paper", "text"]),
    ("phone", ["téléphone", "telephone", "smartphone", "phone"]),
    ("art", ["art", "peinture", "dessin", "tableau", "painting", "drawing"]),
    ("museum", ["musée", "musee", "museum"]),
    ("night", ["nuit", "nocturne", "night"]),
    ("fireworks", ["feu d’artifice", "feux d’artifice", "fireworks"]),
    ("water", ["eau", "cascade", "water", "waterfall"]),
    ("bridge", ["pont", "bridge"]),
    ("road", ["route", "autoroute", "road", "highway"]),
    ("indoor", ["intérieur", "interieur", "dedans", "indoor"]),
    ("outdoor", ["extérieur", "exterieur", "dehors", "outdoor"]),
    ("weapon", ["arme", "armes", "arme à feu", "arme a feu", "pistolet", "fusil", "couteau", "épée", "epee", "weapon", "weapons", "firearm", "gun", "rifle", "knife", "sword"]),
    ("green", ["vert", "verte", "verts", "vertes", "verdure", "green"]),
    ("red", ["rouge", "rouges", "red"]),
    ("blue", ["bleu", "bleue", "bleus", "bleues", "blue"]),
    ("yellow", ["jaune", "jaunes", "yellow"]),
    ("orange color", ["orange", "oranges", "couleur orange", "orange color"]),
    ("purple", ["violet", "violette", "violets", "violettes", "mauve", "purple"]),
    ("pink", ["rose", "roses", "pink"]),
    ("black", ["noir", "noire", "noirs", "noires", "black"]),
    ("white", ["blanc", "blanche", "blancs", "blanches", "white"]),
    ("gray", ["gris", "grise", "grises", "grey", "gray"]),
    ("brown", ["marron", "marrons", "brun", "brune", "brown"]),
]


class ImageEncoder(torch.nn.Module):
    def __init__(self, model: CLIPModel) -> None:
        super().__init__()
        self.model = model

    def forward(self, pixel_values: torch.Tensor) -> torch.Tensor:
        output = self.model.get_image_features(pixel_values=pixel_values)
        features = output.pooler_output if hasattr(output, "pooler_output") else output
        return features / torch.linalg.vector_norm(features, dim=-1, keepdim=True).clamp_min(1e-12)


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def quantize(vector: np.ndarray) -> tuple[float, str]:
    maximum = float(np.max(np.abs(vector)))
    scale = maximum / 127.0 if maximum > 0 else 1.0
    values = np.clip(np.rint(vector / scale), -127, 127).astype(np.int8)
    return scale, base64.b64encode(values.tobytes()).decode("ascii")


def load_categories() -> tuple[list[tuple[str, list[str]]], str]:
    document = json.loads(EXTENDED_VOCABULARY_PATH.read_text(encoding="utf-8"))
    if document.get("schemaVersion") != 1 or not isinstance(document.get("entries"), list):
        raise RuntimeError("Invalid extended visual vocabulary")
    extended = []
    for entry in document["entries"]:
        category = entry.get("category")
        terms = entry.get("terms")
        if not isinstance(category, str) or not category.strip() or not isinstance(terms, list):
            raise RuntimeError("Invalid extended visual vocabulary entry")
        clean_terms = [term for term in terms if isinstance(term, str) and term.strip()]
        if not clean_terms:
            raise RuntimeError("Empty extended visual vocabulary entry")
        extended.append((category, clean_terms))
    return [*CATEGORIES, *extended], sha256(EXTENDED_VOCABULARY_PATH)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--catalog-only", action="store_true")
    parser.add_argument("--offline", action="store_true")
    parser.add_argument("--text-batch-size", type=int, default=128)
    args = parser.parse_args()
    if args.text_batch_size < 1 or args.text_batch_size > 1024:
        raise RuntimeError("The text batch size must be between 1 and 1024")
    args.output.mkdir(parents=True, exist_ok=True)

    weights = Path(hf_hub_download(
        MODEL_ID,
        "model.safetensors",
        revision=MODEL_REVISION,
        local_files_only=args.offline,
    ))
    actual_weights_hash = sha256(weights)
    if actual_weights_hash != MODEL_WEIGHTS_SHA256:
        raise RuntimeError(f"Unexpected TinyCLIP weights hash: {actual_weights_hash}")

    model = CLIPModel.from_pretrained(
        MODEL_ID,
        revision=MODEL_REVISION,
        local_files_only=args.offline,
        torch_dtype=torch.float32,
    ).eval()
    tokenizer = AutoTokenizer.from_pretrained(
        MODEL_ID,
        revision=MODEL_REVISION,
        local_files_only=args.offline,
    )

    image_path = args.output / "tinyclip-image-v1.onnx"
    if args.catalog_only:
        if not image_path.is_file():
            raise RuntimeError(f"Existing image model not found: {image_path}")
    else:
        dummy_image = torch.zeros((1, 3, 224, 224), dtype=torch.float32)
        torch.onnx.export(
            ImageEncoder(model),
            (dummy_image,),
            image_path,
            input_names=["pixel_values"],
            output_names=["image_embedding"],
            opset_version=18,
            dynamo=False,
        )

    categories, vocabulary_sha256 = load_categories()
    vectors = []
    for start in range(0, len(categories), args.text_batch_size):
        batch = categories[start:start + args.text_batch_size]
        prompts = [f"a photo of {category}" for category, _ in batch]
        tokenized = tokenizer(prompts, padding="max_length", max_length=77, truncation=True, return_tensors="pt")
        with torch.inference_mode():
            output = model.get_text_features(**tokenized)
            features = output.pooler_output if hasattr(output, "pooler_output") else output
            features = features / torch.linalg.vector_norm(features, dim=-1, keepdim=True).clamp_min(1e-12)
        vectors.extend(features.cpu().numpy())
    catalog = []
    for (category, terms), vector in zip(categories, vectors, strict=True):
        scale, encoded = quantize(vector)
        catalog.append({
            "category": category,
            "terms": terms,
            "quantizationScale": scale,
            "quantizedEmbedding": encoded,
        })

    catalog_path = args.output / "tinyclip-keywords-fr-en-v1.json"
    catalog_path.write_text(json.dumps({
        "schemaVersion": 1,
        "modelId": MODEL_EXPORT_ID,
        "sourceModel": MODEL_ID,
        "sourceRevision": MODEL_REVISION,
        "sourceWeightsSha256": actual_weights_hash,
        "imageModelSha256": sha256(image_path),
        "vocabularySourceSha256": vocabulary_sha256,
        "entries": catalog,
    }, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    if catalog_path.stat().st_size > MAXIMUM_CATALOG_BYTES:
        raise RuntimeError(f"The catalog exceeds {MAXIMUM_CATALOG_BYTES} bytes")

    print(json.dumps({
        "model": str(image_path),
        "modelSha256": sha256(image_path),
        "modelBytes": image_path.stat().st_size,
        "catalog": str(catalog_path),
        "catalogSha256": sha256(catalog_path),
        "categories": len(catalog),
    }, indent=2))


if __name__ == "__main__":
    main()
