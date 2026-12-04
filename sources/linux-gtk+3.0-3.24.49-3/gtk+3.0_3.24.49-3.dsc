-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: gtk+3.0
Binary: libgtk-3-0t64, libgtk-3-0-udeb, libgtk-3-common, libgtk-3-bin, libgtk-3-dev, libgtk-3-doc, gtk-3-examples, gir1.2-gtk-3.0, gtk-update-icon-cache, libgail-3-0t64, libgail-3-dev, libgail-3-doc
Architecture: any all
Version: 3.24.49-3
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Simon McVittie <smcv@debian.org>, Dmitry Shachnev <mitya57@debian.org>, Jeremy Bícha <jbicha@ubuntu.com>
Homepage: https://www.gtk.org/
Standards-Version: 4.7.0
Vcs-Browser: https://salsa.debian.org/gnome-team/gtk3
Vcs-Git: https://salsa.debian.org/gnome-team/gtk3.git
Testsuite: autopkgtest
Testsuite-Triggers: adwaita-icon-theme, at-spi2-core, build-essential, dbus-daemon, dpkg-dev, dpkg-repack, gnome-desktop-testing, librsvg2-common, python3-gi, xauth, xvfb
Build-Depends: adwaita-icon-theme (>= 45.0-4~) <!nocheck>, at-spi2-core <!nocheck>, dbus-daemon <!nocheck>, debhelper-compat (= 13), dh-sequence-gir, docbook-xml <!nodoc>, docbook-xsl <!nodoc>, dpkg-dev (>= 1.22.5), fonts-cantarell <!nocheck>, fonts-dejavu-core <!nocheck>, gir1.2-atk-1.0-dev <pkg.gobject-introspection.todo>, gir1.2-cairo-1.0-dev | libgirepository1.0-dev, gir1.2-gdkpixbuf-2.0-dev, gir1.2-gio-2.0-dev | libgirepository1.0-dev, gir1.2-pango-1.0-dev, gir1.2-xlib-2.0-dev | libgirepository1.0-dev, gnome-pkg-tools (>= 0.11), gobject-introspection (>= 1.78.1-9~) | libgirepository1.0-dev (>= 1.41.3), gobject-introspection (>= 1.78.1-9~) <cross>, gsettings-desktop-schemas <!nocheck>, libatk-bridge2.0-dev (>= 2.15.1), libatk1.0-dev (>= 2.35.1), libcairo2-dev (>= 1.14.0), libcloudproviders-dev (>= 0.3.2), libcolord-dev (>= 0.1.9), libcups2-dev (>= 1.7), libegl1-mesa-dev [linux-any], libepoxy-dev (>= 1.4), libfontconfig-dev, libfreetype-dev (>= 2.7.1), libfribidi-dev (>= 0.19.7), libgdk-pixbuf-2.0-dev (>= 2.40.0), libglib2.0-dev (>= 2.57.2), libharfbuzz-dev (>= 2.2.0), libjson-glib-dev:native, libpango1.0-dev (>= 1.44.0), librsvg2-common [amd64 arm64 armel armhf i386 mips64el mipsel ppc64el s390x powerpc ppc64 riscv64 sparc64] <!nocheck>, libsysprof-capture-4-dev (>= 3.40.1) [amd64 arm64 armel armhf i386 mips64el ppc64el riscv64 s390x hppa loong64 powerpc ppc64 sh4], libwayland-dev (>= 1.23) [linux-any], libx11-dev, libxcomposite-dev, libxcursor-dev, libxdamage-dev, libxext-dev, libxfixes-dev, libxi-dev, libxinerama-dev, libxkbcommon-dev (>= 0.2.0), libxkbfile-dev, libxml2-utils, libxrandr-dev (>= 2:1.5.0), meson (>= 0.60.0), ninja-build, pkgconf, pkgconf:native, sassc, wayland-protocols (>= 1.41) [linux-any], xauth <!nocheck>, xsltproc <!nodoc>, xvfb <!nocheck>
Build-Depends-Indep: gtk-doc-tools (>= 1.20) <!nodoc>, libatk1.0-doc <!nodoc>, libcairo2-doc <!nodoc>, libglib2.0-doc <!nodoc>, libpango1.0-doc <!nodoc>
Package-List:
 gir1.2-gtk-3.0 deb introspection optional arch=any
 gtk-3-examples deb x11 optional arch=any
 gtk-update-icon-cache deb misc optional arch=any
 libgail-3-0t64 deb libs optional arch=any
 libgail-3-dev deb libdevel optional arch=any
 libgail-3-doc deb doc optional arch=all profile=!nodoc
 libgtk-3-0-udeb udeb debian-installer optional arch=any profile=!noudeb
 libgtk-3-0t64 deb libs optional arch=any
 libgtk-3-bin deb misc optional arch=any
 libgtk-3-common deb misc optional arch=all
 libgtk-3-dev deb libdevel optional arch=any
 libgtk-3-doc deb doc optional arch=all profile=!nodoc
Checksums-Sha1:
 ff93d9633771376f74aa6f3d1a6ec96bc26f7565 13450556 gtk+3.0_3.24.49.orig.tar.xz
 f499d0389ef95234de76704c23cb71fdd1f61082 3652680 gtk+3.0_3.24.49-3.debian.tar.xz
Checksums-Sha256:
 5ea52c6a28f0e5ecf2e9a3c2facbb30d040b73871fcd5f33cd1317e9018a146e 13450556 gtk+3.0_3.24.49.orig.tar.xz
 0d20b6ef612ca462929f0f27ad0e359881938a7e44088687f2ce632a4bc0fcd7 3652680 gtk+3.0_3.24.49-3.debian.tar.xz
Files:
 0d8f0c49d5232fb9948595d8ff16f2a5 13450556 gtk+3.0_3.24.49.orig.tar.xz
 57f621c0ad99f7d4b3e3568031e5b372 3652680 gtk+3.0_3.24.49-3.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEETQvhLw5HdtiqzpaW5mx3Wuv+bH0FAmfocHYACgkQ5mx3Wuv+
bH1THRAArmje0Zxi4d0zvnrb+UnSXigAhZYs8mtPGuLvOQmWu3aKM3g8KaLyzAkB
/Kz84Tu/KYy7CJaPhOQ9FYa2bWdwHdH8rBRlEMMNQY/VWDJh7sDx/Tw6a02IDxIP
1oOrVsPiclq47HxRLUj0sA7Gm+2ASarKfv90bzCctIdBQ7P5QtIUoY9ZxoORD8TX
vsXxtzqRMX4/GgWcjOa25UZT9PpDwgyk5Lk/C6db0jW7Rap0GSvl2Znq73vi7Uvs
05enXzsM3X5RTqoKC+9pAHufR965jM/a2zRznQEhhPR0rJNI3+PE/rKxVWQJQXaF
WjdowjZ4DpfqmtOgmdKv5Tp5CTbCzQay+09okiN1VXM/z4p5gfQdCif/hWjIsXtm
meh6hHy9l0xjonXQAjoOCdNANNWL+8MVn5n31o+euPYL4g77hZuZVqh+WUPz7guC
uD9Cg1wyQmYf3/XRWed4La0Fuoz9W86CV2EBpnnzm2VRxVTzwBzeMGoeU+tsrBjq
HcKTKp9y+ipjD44EHrhOgTrVg7RPMSLIurbsCPLO2X/S0Jhqelm3jXcralrTqcqZ
laXWuRgQ3HEnT4PqhtPwr8hg2J2NDMZreQAL5g8E6JgnP6+6BwQsGdAW9RvplbIp
HLTKDZUXe1Uhb4xPsddqGQ8Qw0q+VzDU2KhVb4CemBRotytJn6I=
=OOpX
-----END PGP SIGNATURE-----
