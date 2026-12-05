# Compléments de sources d'AndroLink 0.8.22

Cette étiquette complète `sources-0.8.22`. Elle contient le code source des composants tiers d'AndroLink 0.8.22 dont la licence n'oblige pas à le fournir : Android Debug Bridge (platform-tools) 37.0.1, .NET Runtime 10.0.11, WPF 10.0.11, Windows Forms 10.0.11, ClosedXML.Parser 2.0.0, ClosedXML 0.105.1, Community.MarcusW.VncClient 2.0.8, DocumentFormat.OpenXml.Framework 3.1.1, DocumentFormat.OpenXml 3.1.1, ExcelDataReader 3.9.0, ExcelNumberFormat 1.1.0, Microsoft.Extensions.DependencyInjection.Abstractions 10.0.2, Microsoft.Extensions.Logging.Abstractions 10.0.2, RBush.Signed 4.0.0, SSH.NET 2026.0.0, SixLabors.Fonts 1.0.0, System.Numerics.Tensors 9.0.0, Inno Setup 7.1.0. Les bibliothèques Android du compagnon (AndroidX, Kotlin, kotlinx.coroutines, JSpecify) sont dans `sources/android`, en archives de sources de Maven.

Chaque archive vient du dépôt officiel du projet, à la version ou au commit exact indiqué dans `sources/complements-manifest.json`. Pour ADB, Google n'a pas publié d'étiquette de source pour les versions 36 et 37 : l'archive est le dernier état public du module adb d'AOSP. BouncyCastle est déjà dans `sources-0.8.22` quand cette version le contient. Le code source d'ONNX Runtime 1.29.0 n'est pas inclus : son dépôt officiel est actuellement introuvable sur GitHub.

- `sources/` : une archive par composant.
- `SHA256SUMS.txt` : l'empreinte SHA-256 de chaque fichier de cette étiquette.

---

# AndroLink 0.8.22 source complements

This tag completes `sources-0.8.22`. It holds the source code of the third-party components of AndroLink 0.8.22 whose license does not require providing it: Android Debug Bridge (platform-tools) 37.0.1, .NET Runtime 10.0.11, WPF 10.0.11, Windows Forms 10.0.11, ClosedXML.Parser 2.0.0, ClosedXML 0.105.1, Community.MarcusW.VncClient 2.0.8, DocumentFormat.OpenXml.Framework 3.1.1, DocumentFormat.OpenXml 3.1.1, ExcelDataReader 3.9.0, ExcelNumberFormat 1.1.0, Microsoft.Extensions.DependencyInjection.Abstractions 10.0.2, Microsoft.Extensions.Logging.Abstractions 10.0.2, RBush.Signed 4.0.0, SSH.NET 2026.0.0, SixLabors.Fonts 1.0.0, System.Numerics.Tensors 9.0.0, Inno Setup 7.1.0. The companion's Android libraries (AndroidX, Kotlin, kotlinx.coroutines, JSpecify) are in `sources/android`, as Maven source archives.

Each archive comes from the project's official repository, at the exact version or commit given in `sources/complements-manifest.json`. For ADB, Google has published no source tag for versions 36 and 37: the archive is the last public state of the AOSP adb module. BouncyCastle is already in `sources-0.8.22` when this version contains it. The source code of ONNX Runtime 1.29.0 is not included: its official repository cannot currently be found on GitHub.

- `sources/`: one archive per component.
- `SHA256SUMS.txt`: the SHA-256 of every file of this tag.
