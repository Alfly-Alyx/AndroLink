# Codes sources des composants tiers d'AndroLink

## AndroLink 0.8.13

Cette version ne livrait pas encore les sources de ses composants tiers. Ils ont été reconnus dans son archive portable publiée, par l'empreinte SHA-256 de chacun de leurs fichiers. Cette étiquette contient leur code source : aurora-4.7.5 4.7.5, aurora-4.8.4 4.8.4, dav1d 1.5.3, fdroid-1012051 1.12.1, fdroid-1015056 1.15.6, fdroid-1023052 1.23.2, ffmpeg 8.1.2, libusb 1.0.30, linux-dnsmasq-2.85-1+deb11u2 2.85-1+deb11u2, linux-dnsmasq-2.90-4~deb12u2 2.90-4~deb12u2, linux-dnsmasq-2.91-1+deb13u1 2.91-1+deb13u1, linux-gtk+3.0-3.24.27-1pureos4 3.24.27-1pureos4, linux-gtk+3.0-3.24.38-2~deb12u3 3.24.38-2~deb12u3, linux-gtk+3.0-3.24.38-2~deb12u3pureos3 3.24.38-2~deb12u3pureos3, linux-gtk+3.0-3.24.49-3 3.24.49-3, linux-pygobject-3.40.1-1~pureos1 3.40.1-1~pureos1, linux-pygobject-3.42.2-3 3.42.2-3, linux-pygobject-3.50.0-4 3.50.0-4, linux-python-cryptography-3.3.2-1+deb11u1 3.3.2-1+deb11u1, linux-python-cryptography-38.0.4-3+deb12u1 38.0.4-3+deb12u1, linux-python-cryptography-43.0.0-3+deb13u1 43.0.0-3+deb13u1, linux-syncevolution-2.0.0-1+20211029~pureos1 2.0.0-1+20211029~pureos1, linux-syncevolution-2.0.0-3 2.0.0-3, linux-x11vnc-0.9.16-7 0.9.16-7, linux-x11vnc-0.9.16-9 0.9.16-9, linux-x11vnc-0.9.17-1 0.9.17-1, scrcpy 4.1, sdl 3.4.12, tigervnc 1.16.2, wolf 1.0b4, omw-en 2.0. Le vocabulaire visuel dérivé de WOLF et ses scripts sont dans `sources/visual-vocabulary`. S'y ajoutent les sources des bibliothèques intégrées à des fichiers identiques dans cette version : bibliothèques de TigerVNC 1.16.2 (`sources/tigervnc-deps`); bibliothèques de F-Droid et d'Aurora Store (`sources/fdroid-aurora-deps`); BouncyCastle.Cryptography 2.7.0 (`sources/bouncycastle-csharp`).

Les archives sont les archives officielles de chaque projet, avec les empreintes données dans `sources/redistribution-manifest.json`. ADB et le pilote USB de Google, .NET et les bibliothèques sous licence MIT ont leurs avis livrés avec AndroLink.

Cette branche contient le code source des logiciels d'autres auteurs livrés avec AndroLink. Elle n'est jamais réécrite ni supprimée. Chaque version d'AndroLink a son étiquette (tag).

- `sources/` : une archive de sources par composant, rangée dans le dossier du composant.
- `SHA256SUMS.txt` : l'empreinte SHA-256 de chaque fichier de cette étiquette.

---

# Source code of AndroLink's third-party components

## AndroLink 0.8.13

This version did not ship the sources of its third-party components yet. They were recognized in its published portable archive, by the SHA-256 of each of their files. This tag holds their source code: aurora-4.7.5 4.7.5, aurora-4.8.4 4.8.4, dav1d 1.5.3, fdroid-1012051 1.12.1, fdroid-1015056 1.15.6, fdroid-1023052 1.23.2, ffmpeg 8.1.2, libusb 1.0.30, linux-dnsmasq-2.85-1+deb11u2 2.85-1+deb11u2, linux-dnsmasq-2.90-4~deb12u2 2.90-4~deb12u2, linux-dnsmasq-2.91-1+deb13u1 2.91-1+deb13u1, linux-gtk+3.0-3.24.27-1pureos4 3.24.27-1pureos4, linux-gtk+3.0-3.24.38-2~deb12u3 3.24.38-2~deb12u3, linux-gtk+3.0-3.24.38-2~deb12u3pureos3 3.24.38-2~deb12u3pureos3, linux-gtk+3.0-3.24.49-3 3.24.49-3, linux-pygobject-3.40.1-1~pureos1 3.40.1-1~pureos1, linux-pygobject-3.42.2-3 3.42.2-3, linux-pygobject-3.50.0-4 3.50.0-4, linux-python-cryptography-3.3.2-1+deb11u1 3.3.2-1+deb11u1, linux-python-cryptography-38.0.4-3+deb12u1 38.0.4-3+deb12u1, linux-python-cryptography-43.0.0-3+deb13u1 43.0.0-3+deb13u1, linux-syncevolution-2.0.0-1+20211029~pureos1 2.0.0-1+20211029~pureos1, linux-syncevolution-2.0.0-3 2.0.0-3, linux-x11vnc-0.9.16-7 0.9.16-7, linux-x11vnc-0.9.16-9 0.9.16-9, linux-x11vnc-0.9.17-1 0.9.17-1, scrcpy 4.1, sdl 3.4.12, tigervnc 1.16.2, wolf 1.0b4, omw-en 2.0. The visual vocabulary derived from WOLF and its scripts are in `sources/visual-vocabulary`. Added to them are the sources of the libraries built into files identical in this version: libraries of TigerVNC 1.16.2 (`sources/tigervnc-deps`); libraries of F-Droid and Aurora Store (`sources/fdroid-aurora-deps`); BouncyCastle.Cryptography 2.7.0 (`sources/bouncycastle-csharp`).

The archives are each project's official archives, with the SHA-256 given in `sources/redistribution-manifest.json`. Google's ADB and USB driver, .NET and the MIT-licensed libraries have their notices shipped with AndroLink.

This branch holds the source code of the software by other authors shipped with AndroLink. It is never rewritten or deleted. Each AndroLink version has its own tag.

- `sources/`: one source archive per component, in the component's folder.
- `SHA256SUMS.txt`: the SHA-256 of every file of this tag.
