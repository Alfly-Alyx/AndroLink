# Codes sources des composants tiers d'AndroLink

Cette branche contient le code source des logiciels d'autres auteurs livrés avec AndroLink (installateur et archives portables). Elle n'est jamais réécrite ni supprimée. Chaque version d'AndroLink a son étiquette (tag) : les sources qui correspondent à une version se trouvent sous l'étiquette de cette version.

- `sources/` : une archive de sources par composant, rangée dans le dossier du composant.
- `sources/redistribution-manifest.json` : pour chaque composant, sa version, sa licence, l'adresse d'origine de chaque archive, son empreinte SHA-256 et les fichiers d'AndroLink qu'elle concerne.
- `sources/onnxruntime/` : la source d'ONNX Runtime 1.29.0, découpée en parties.
- `androlink-umtp/` : les sources complètes de `androlink-mtp-worker` (uMTP-Responder modifié pour AndroLink, GPL-3.0 ou ultérieure).
- `SHA256SUMS.txt` : l'empreinte SHA-256 de chaque fichier de cette branche.

Les textes des licences et les avis restent livrés avec AndroLink (dossier `licenses`, et Paramètres › À propos › Composants tiers et licences).

---

# Source code of AndroLink's third-party components

This branch contains the source code of the software by other authors shipped with AndroLink (installer and portable archives). It is never rewritten or deleted. Each AndroLink version has its own tag: the sources that match a version are under the tag of that version.

- `sources/`: one source archive per component, in the component's folder.
- `sources/redistribution-manifest.json`: for each component, its version, its license, the original address of each archive, its SHA-256 and the AndroLink files it covers.
- `sources/onnxruntime/`: the source of ONNX Runtime 1.29.0, split into parts.
- `androlink-umtp/`: the complete source of `androlink-mtp-worker` (uMTP-Responder modified for AndroLink, GPL-3.0-or-later).
- `SHA256SUMS.txt`: the SHA-256 of every file of this branch.

The license texts and notices are still shipped with AndroLink (`licenses` folder, and Paramètres › À propos › Composants tiers et licences).
