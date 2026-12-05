# Bibliothèques intégrées au visualiseur TigerVNC 1.16.2

Le visualiseur TigerVNC 1.16.2 pour Windows livré avec AndroLink (`tools/tigervnc/vncviewer64-1.16.2.exe`, publié par le projet TigerVNC) est compilé avec MXE et contient ces bibliothèques de façon statique. Leurs noms et versions sont écrits dans le programme lui-même :
GCC 11.4.0 (bibliothèques d'exécution), mingw-w64 12.0.0, GMP 6.3.0, Nettle 3.9.1, GnuTLS 3.7.11, libtasn1 4.19.0, libidn2 2.3.0, libunistring 1.1, libiconv 1.17, gettext 0.21.1, libjpeg-turbo 3.0.1, pixman 0.43.4, zlib 1.3.1, FLTK 1.3.8.

- Chaque archive vient du site officiel de son projet et a l'empreinte SHA-256 donnée par la recette MXE correspondante.
- `mxe-799e3cf77e….tar.gz` : MXE (github.com/mxe/mxe) au commit 799e3cf77e071791bf868a7935c9f49f0940e150 (18/06/2024), avec les recettes et les correctifs appliqués à ces bibliothèques.
- **Limite** : le commit MXE exact utilisé par le projet TigerVNC n'est pas publié. Toutes les versions lues dans le programme correspondent à MXE entre le 05/06/2024 (commit 29894c0c51) et le 18/06/2024 (commit 799e3cf77e), et les recettes de ces bibliothèques ne changent pas dans cet intervalle. GMP 6.3.0 et FLTK 1.3.8 ne sont pas lisibles dans le programme : ce sont les versions de MXE dans cet intervalle.

---

# Libraries built into the TigerVNC 1.16.2 viewer

The TigerVNC 1.16.2 Windows viewer shipped with AndroLink (`tools/tigervnc/vncviewer64-1.16.2.exe`, published by the TigerVNC project) is built with MXE and statically contains these libraries, whose names and versions are written in the program itself:
GCC 11.4.0 (runtime libraries), mingw-w64 12.0.0, GMP 6.3.0, Nettle 3.9.1, GnuTLS 3.7.11, libtasn1 4.19.0, libidn2 2.3.0, libunistring 1.1, libiconv 1.17, gettext 0.21.1, libjpeg-turbo 3.0.1, pixman 0.43.4, zlib 1.3.1, FLTK 1.3.8.

- Each archive comes from its project's official site and has the SHA-256 given by the matching MXE recipe.
- `mxe-799e3cf77e….tar.gz`: MXE (github.com/mxe/mxe) at commit 799e3cf77e071791bf868a7935c9f49f0940e150 (2024-06-18), with the recipes and patches applied to these libraries.
- **Limitation**: the exact MXE commit used by the TigerVNC project is not published. Every version read in the program matches MXE between 2024-06-05 (commit 29894c0c51) and 2024-06-18 (commit 799e3cf77e), and the recipes of these libraries do not change in that range. GMP 6.3.0 and FLTK 1.3.8 cannot be read in the program: they are MXE's versions in that range.
