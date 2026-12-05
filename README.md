# Codes sources des composants tiers d'AndroLink

## AndroLink 0.8.22

Cette étiquette contient les sources livrées avec AndroLink 0.8.22, octet pour octet comme dans sa release (dossier `sources/`, `tools/intelligent-worker/sources/` quand il existait, et `androlink-umtp/`, livré dans `licenses/linux-mtp`). S'y ajoutent les sources publiées depuis pour les mêmes fichiers, identiques dans cette version : bibliothèques de TigerVNC 1.16.2 (`sources/tigervnc-deps`), de F-Droid et d'Aurora Store (`sources/fdroid-aurora-deps`) et BouncyCastle.Cryptography 2.7.0 (`sources/bouncycastle-csharp`).

Cette branche contient le code source des logiciels d'autres auteurs livrés avec AndroLink (installateur et archives portables). Elle n'est jamais réécrite ni supprimée. Chaque version d'AndroLink a son étiquette (tag) : les sources qui correspondent à une version se trouvent sous l'étiquette de cette version.

- `sources/` : une archive de sources par composant, rangée dans le dossier du composant.
- `sources/redistribution-manifest.json` : pour chaque composant, sa version, sa licence, l'adresse d'origine de chaque archive, son empreinte SHA-256 et les fichiers d'AndroLink qu'elle concerne.
- `androlink-umtp/` : les sources complètes de `androlink-mtp-worker` (uMTP-Responder modifié pour AndroLink, GPL-3.0 ou ultérieure).
- `SHA256SUMS.txt` : l'empreinte SHA-256 de chaque fichier de cette branche.

Les textes des licences et les avis restent livrés avec AndroLink (dossier `licenses`, et Paramètres › À propos › Composants tiers et licences).

---

# Source code of AndroLink's third-party components

## AndroLink 0.8.22

This tag holds the sources shipped with AndroLink 0.8.22, byte for byte as in its release (`sources/` folder, `tools/intelligent-worker/sources/` when it existed, and `androlink-umtp/`, shipped in `licenses/linux-mtp`). Added to them are the sources published since for the same files, identical in this version: libraries of TigerVNC 1.16.2 (`sources/tigervnc-deps`), of F-Droid and Aurora Store (`sources/fdroid-aurora-deps`) and BouncyCastle.Cryptography 2.7.0 (`sources/bouncycastle-csharp`).

This branch contains the source code of the software by other authors shipped with AndroLink (installer and portable archives). It is never rewritten or deleted. Each AndroLink version has its own tag: the sources that match a version are under the tag of that version.

- `sources/`: one source archive per component, in the component's folder.
- `sources/redistribution-manifest.json`: for each component, its version, its license, the original address of each archive, its SHA-256 and the AndroLink files it covers.
- `androlink-umtp/`: the complete source of `androlink-mtp-worker` (uMTP-Responder modified for AndroLink, GPL-3.0-or-later).
- `SHA256SUMS.txt`: the SHA-256 of every file of this branch.

The license texts and notices are still shipped with AndroLink (`licenses` folder, and Paramètres › À propos › Composants tiers et licences).
