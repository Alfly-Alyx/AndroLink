# Compléments de sources d'AndroLink 0.5.3

Cette étiquette complète `sources-0.5.3`. Elle contient le code source des composants tiers d'AndroLink 0.5.3 dont la licence n'oblige pas à le fournir : Android Debug Bridge (platform-tools) 36.0.0, .NET Runtime 8.0.30, WPF 8.0.30, Windows Forms 8.0.30, ClosedXML.Parser 2.0.0, ClosedXML 0.105.1, DocumentFormat.OpenXml.Framework 3.1.1, DocumentFormat.OpenXml 3.1.1, ExcelDataReader 3.9.0, ExcelNumberFormat 1.1.0, RBush.Signed 4.0.0, SixLabors.Fonts 1.0.0, System.IO.Packaging 8.0.1, System.Security.Cryptography.ProtectedData 8.0.0, System.Text.Encoding.CodePages 8.0.0, Inno Setup 7.1.0. Les fichiers de cette version ne sont plus disponibles : ses composants ont été relevés dans l'historique du code d'AndroLink (compilé avec .NET 8 autonome) et leurs versions sont celles de la 0.8.0, construite le même mois.

Chaque archive vient du dépôt officiel du projet, à la version ou au commit exact indiqué dans `sources/complements-manifest.json`. Pour ADB, Google n'a pas publié d'étiquette de source pour les versions 36 et 37 : l'archive est le dernier état public du module adb d'AOSP. BouncyCastle est déjà dans `sources-0.5.3` quand cette version le contient.

- `sources/` : une archive par composant.
- `SHA256SUMS.txt` : l'empreinte SHA-256 de chaque fichier de cette étiquette.

---

# AndroLink 0.5.3 source complements

This tag completes `sources-0.5.3`. It holds the source code of the third-party components of AndroLink 0.5.3 whose license does not require providing it: Android Debug Bridge (platform-tools) 36.0.0, .NET Runtime 8.0.30, WPF 8.0.30, Windows Forms 8.0.30, ClosedXML.Parser 2.0.0, ClosedXML 0.105.1, DocumentFormat.OpenXml.Framework 3.1.1, DocumentFormat.OpenXml 3.1.1, ExcelDataReader 3.9.0, ExcelNumberFormat 1.1.0, RBush.Signed 4.0.0, SixLabors.Fonts 1.0.0, System.IO.Packaging 8.0.1, System.Security.Cryptography.ProtectedData 8.0.0, System.Text.Encoding.CodePages 8.0.0, Inno Setup 7.1.0. The files of this version are no longer available: its components were found in the history of AndroLink's code (built with self-contained .NET 8) and their versions are those of 0.8.0, built the same month.

Each archive comes from the project's official repository, at the exact version or commit given in `sources/complements-manifest.json`. For ADB, Google has published no source tag for versions 36 and 37: the archive is the last public state of the AOSP adb module. BouncyCastle is already in `sources-0.5.3` when this version contains it.

- `sources/`: one archive per component.
- `SHA256SUMS.txt`: the SHA-256 of every file of this tag.
