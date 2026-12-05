# Codes sources des composants tiers d'AndroLink

## AndroLink 0.8.11

Cette version ne livrait pas encore les sources de ses composants tiers. Ils ont été reconnus dans son archive portable publiée, par l'empreinte SHA-256 de chacun de leurs fichiers. Cette étiquette contient leur code source : scrcpy 4.1, ffmpeg 8.1.2, dav1d 1.5.3, sdl 3.4.12, libusb 1.0.30, tigervnc 1.16.2. S'y ajoutent les sources des bibliothèques intégrées à des fichiers identiques dans cette version : bibliothèques de TigerVNC 1.16.2 (`sources/tigervnc-deps`); BouncyCastle.Cryptography 2.7.0 (`sources/bouncycastle-csharp`).

Les archives sont les archives officielles de chaque projet, avec les empreintes données dans `sources/redistribution-manifest.json`. ADB et le pilote USB de Google, .NET et les bibliothèques sous licence MIT ont leurs avis livrés avec AndroLink.

Cette branche contient le code source des logiciels d'autres auteurs livrés avec AndroLink. Elle n'est jamais réécrite ni supprimée. Chaque version d'AndroLink a son étiquette (tag).

- `sources/` : une archive de sources par composant, rangée dans le dossier du composant.
- `SHA256SUMS.txt` : l'empreinte SHA-256 de chaque fichier de cette étiquette.

---

# Source code of AndroLink's third-party components

## AndroLink 0.8.11

This version did not ship the sources of its third-party components yet. They were recognized in its published portable archive, by the SHA-256 of each of their files. This tag holds their source code: scrcpy 4.1, ffmpeg 8.1.2, dav1d 1.5.3, sdl 3.4.12, libusb 1.0.30, tigervnc 1.16.2. Added to them are the sources of the libraries built into files identical in this version: libraries of TigerVNC 1.16.2 (`sources/tigervnc-deps`); BouncyCastle.Cryptography 2.7.0 (`sources/bouncycastle-csharp`).

The archives are each project's official archives, with the SHA-256 given in `sources/redistribution-manifest.json`. Google's ADB and USB driver, .NET and the MIT-licensed libraries have their notices shipped with AndroLink.

This branch holds the source code of the software by other authors shipped with AndroLink. It is never rewritten or deleted. Each AndroLink version has its own tag.

- `sources/`: one source archive per component, in the component's folder.
- `SHA256SUMS.txt`: the SHA-256 of every file of this tag.
