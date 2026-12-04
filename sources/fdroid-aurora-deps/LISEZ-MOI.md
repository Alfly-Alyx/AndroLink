# Bibliothèques intégrées aux applications F-Droid et Aurora Store

AndroLink livre les APK officiels de F-Droid (1.12.1, 1.15.6, 1.23.2) et d'Aurora Store (4.7.5, 4.8.4). Leurs propres sources sont dans `sources/fdroid-*` et `sources/aurora-*`. Ce dossier contient les sources des bibliothèques que ces APK intègrent.

- `LISTE.md` : liste complète. Pour chaque bibliothèque, elle donne la version, les applications qui l'utilisent, la taille des sources et la licence. Elle compte 467 couples bibliothèque/version.
- `maven/<groupe>/<artefact>-<version>-sources.jar` : 457 fichiers de sources publiés par les auteurs.
  - Ils viennent uniquement de Maven Central (160 fichiers) et du dépôt Maven de Google (297 fichiers).
  - Chaque fichier a été vérifié avec la somme publiée à côté de lui sur le dépôt : SHA-256 pour 337 fichiers, SHA-1 pour 120. Aucun fichier n'a été rejeté.
  - `PROVENANCE.txt` donne l'adresse exacte de chaque fichier et la somme utilisée.
- `github/` : sources prises au tag exact du dépôt officiel, pour des bibliothèques absentes de ces deux dépôts Maven ou publiées sans sources.
  - `libsu-6.0.0.tar.gz` : github.com/topjohnwu/libsu, tag 6.0.0, commit 8c3e80ffe466b89ff875471e542d77e6a1b480c5. Utilisé par Aurora ; publié seulement sur JitPack.
  - `NetCipher-2.0.0-beta1.tar.gz` : github.com/guardianproject/NetCipher, tag 2.0.0-beta1, commit 8b046d1dfdddaafe3ba8895b764fa8312b046089. Utilisé par F-Droid 1.12.1 ; publié autrefois sur JCenter, qui a fermé.
  - `accesspoint-0.2.0.tar.gz` : github.com/mvdan/accesspoint, tag v0.2.0, commit a2ecc7a9f18addf459c5e24ca0cd65d9a300ca69. Utilisé par F-Droid 1.12.1 ; publié autrefois sur JCenter.
  - `constraintlayout-2.0.1.tar.gz` : github.com/androidx/constraintlayout, tag 2.0.1, commit 272719edf76066c3bee82987012da9349c760233. Il contient `constraintlayout` et `solver`.
  - Ces archives sont produites par GitHub, qui ne publie pas de somme pour elles. Leur SHA-256 est dans `SHA256SUMS.txt`.

## Sans fichier de sources publié (7)
- `androidx.constraintlayout:constraintlayout` et `constraintlayout-solver` 2.0.1 : leurs sources sont dans `github/constraintlayout-2.0.1.tar.gz`.
- `androidx.constraintlayout:constraintlayout` et `constraintlayout-solver` 1.1.3 (F-Droid 1.12.1) : **non trouvées au tag exact.**
  - Le code a été développé dans android.googlesource.com/platform/frameworks/opt/sherpa. L'adresse `platform/tools/sherpa` indiquée par la fiche POM n'existe plus.
  - Ce dépôt n'a pas de tag 1.1.3, et github.com/androidx/constraintlayout ne commence qu'à 2.0.
- `com.google.dagger:dagger-lint-aar` 2.57 et 2.60.1 (Aurora) : ce sont les règles de vérification du code de Dagger. Rien ne s'exécute dans l'application. Les sources de Dagger sont sur github.com/google/dagger.
- `com.google.guava:listenablefuture` 9999.0-empty-to-avoid-conflict-with-guava (F-Droid 1.23.2) : un fichier vide, sans code.

## Comment la liste a été établie, et ses limites
- Les dépendances directes ont été relevées dans les sources de chaque version. On a gardé seulement ce qui s'exécute : variante « full », version publiée. Les tests, les outils de compilation et les cibles autres qu'Android ont été écartés.
- Les dépendances indirectes ont ensuite été résolues à partir des fiches POM, en retenant la version la plus haute, comme Gradle.
- Pour F-Droid 1.12.1 et 1.15.6 et pour les deux versions d'Aurora, les versions AndroidX sont celles écrites dans les APK.
- **F-Droid 1.23.2 n'en contient pas.** Ses versions AndroidX ont été alignées par famille, comme Gradle le fait. **Un léger écart de version reste possible pour cette application.**
- Les anciennes bibliothèques `com.android.support` sont remplacées par AndroidX à la compilation (Jetifier). Les bibliothèques AndroidX correspondantes figurent dans la liste.

---

# Libraries built into the F-Droid and Aurora Store apps

AndroLink ships the official F-Droid (1.12.1, 1.15.6, 1.23.2) and Aurora Store (4.7.5, 4.8.4) APKs. Their own sources are in `sources/fdroid-*` and `sources/aurora-*`. This folder holds the sources of the libraries those APKs contain.

- `LISTE.md` (in French): the full list. For each library it gives the version, the apps that use it, the size of its sources and its licence. It has 467 library/version pairs.
- `maven/<group>/<artifact>-<version>-sources.jar`: 457 sources files published by their authors.
  - They come only from Maven Central (160 files) and Google's Maven repository (297 files).
  - Each file was checked against the checksum published next to it in the repository: SHA-256 for 337 files, SHA-1 for 120. No file was rejected.
  - `PROVENANCE.txt` gives the exact address of each file and the checksum used.
- `github/`: sources taken at the exact tag from the official repository, for libraries missing from both Maven repositories or published without sources.
  - `libsu-6.0.0.tar.gz`: github.com/topjohnwu/libsu, tag 6.0.0, commit 8c3e80ffe466b89ff875471e542d77e6a1b480c5. Used by Aurora; published only on JitPack.
  - `NetCipher-2.0.0-beta1.tar.gz`: github.com/guardianproject/NetCipher, tag 2.0.0-beta1, commit 8b046d1dfdddaafe3ba8895b764fa8312b046089. Used by F-Droid 1.12.1; once published on JCenter, which has shut down.
  - `accesspoint-0.2.0.tar.gz`: github.com/mvdan/accesspoint, tag v0.2.0, commit a2ecc7a9f18addf459c5e24ca0cd65d9a300ca69. Used by F-Droid 1.12.1; once published on JCenter.
  - `constraintlayout-2.0.1.tar.gz`: github.com/androidx/constraintlayout, tag 2.0.1, commit 272719edf76066c3bee82987012da9349c760233. It contains `constraintlayout` and `solver`.
  - GitHub generates these archives and publishes no checksum for them. Their SHA-256 is in `SHA256SUMS.txt`.

## No published sources file (7)
- `androidx.constraintlayout:constraintlayout` and `constraintlayout-solver` 2.0.1: their sources are in `github/constraintlayout-2.0.1.tar.gz`.
- `androidx.constraintlayout:constraintlayout` and `constraintlayout-solver` 1.1.3 (F-Droid 1.12.1): **not found at the exact tag.**
  - The code was developed in android.googlesource.com/platform/frameworks/opt/sherpa. The `platform/tools/sherpa` address given by the POM no longer exists.
  - That repository has no 1.1.3 tag, and github.com/androidx/constraintlayout starts at 2.0.
- `com.google.dagger:dagger-lint-aar` 2.57 and 2.60.1 (Aurora): Dagger's code-checking rules. Nothing runs inside the app. Dagger's sources are at github.com/google/dagger.
- `com.google.guava:listenablefuture` 9999.0-empty-to-avoid-conflict-with-guava (F-Droid 1.23.2): an empty file with no code.

## How the list was built, and its limits
- Direct dependencies were read from each version's sources. Only what runs was kept: the "full" variant, release build. Tests, build tools and non-Android targets were left out.
- Transitive dependencies were then resolved from POM files, keeping the highest version, as Gradle does.
- For F-Droid 1.12.1 and 1.15.6 and both Aurora versions, the AndroidX versions are the ones written inside the APKs.
- **F-Droid 1.23.2 does not contain them.** Its AndroidX versions were aligned per family, as Gradle does. **A small version difference remains possible for that app.**
- The old `com.android.support` libraries are replaced by AndroidX at build time (Jetifier). The matching AndroidX libraries are in the list.
