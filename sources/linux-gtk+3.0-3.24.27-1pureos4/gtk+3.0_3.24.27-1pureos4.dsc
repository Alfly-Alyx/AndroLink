-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: gtk+3.0
Binary: libgtk-3-0, libgtk-3-0-udeb, libgtk-3-common, libgtk-3-bin, libgtk-3-dev, libgtk-3-doc, gtk-3-examples, gir1.2-gtk-3.0, gtk-update-icon-cache, libgail-3-0, libgail-3-dev, libgail-3-doc
Architecture: any all
Version: 3.24.27-1pureos4
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Simon McVittie <smcv@debian.org>,
Homepage: https://www.gtk.org/
Standards-Version: 4.5.1
Vcs-Browser: https://salsa.debian.org/gnome-team/gtk3
Vcs-Git: https://salsa.debian.org/gnome-team/gtk3.git
Testsuite: autopkgtest
Testsuite-Triggers: at-spi2-core, build-essential, dbus, gnome-desktop-testing, librsvg2-common, python3-gi, xauth, xvfb
Build-Depends: adwaita-icon-theme <!nocheck>, at-spi2-core <!nocheck>, dbus <!nocheck>, debhelper-compat (= 12), dh-sequence-gir, fonts-cantarell <!nocheck>, fonts-dejavu-core <!nocheck>, gnome-pkg-tools (>= 0.11), gobject-introspection (>= 1.41.3), gsettings-desktop-schemas <!nocheck>, gtk-doc-tools (>= 1.20), libatk-bridge2.0-dev, libatk1.0-dev (>= 2.32.0), libcairo2-dev (>= 1.14.0), libcolord-dev (>= 0.1.9), libcups2-dev (>= 1.7), libegl1-mesa-dev [linux-any], libepoxy-dev (>= 1.4), libfontconfig1-dev, libfribidi-dev (>= 0.19.7), libgdk-pixbuf-2.0-dev (>= 2.40.0) | libgdk-pixbuf2.0-dev (>= 2.40.0), libgirepository1.0-dev (>= 1.39.0), libglib2.0-dev (>= 2.57.2), libharfbuzz-dev (>= 0.9), libjson-glib-dev, libpango1.0-dev (>= 1.41.0), librest-dev, librsvg2-common <!nocheck>, libwayland-dev (>= 1.14.91) [linux-any], libx11-dev, libxcomposite-dev, libxcursor-dev, libxdamage-dev, libxext-dev, libxfixes-dev, libxi-dev, libxinerama-dev, libxkbcommon-dev (>= 0.2.0), libxkbfile-dev, libxml2-utils, libxrandr-dev (>= 2:1.5.0), pkg-config, sassc, wayland-protocols (>= 1.14) [linux-any], xauth <!nocheck>, xvfb <!nocheck>
Build-Depends-Indep: docbook-xml, docbook-xsl, libatk1.0-doc, libcairo2-doc, libglib2.0-doc, libpango1.0-doc, xsltproc
Package-List:
 gir1.2-gtk-3.0 deb introspection optional arch=any
 gtk-3-examples deb x11 optional arch=any
 gtk-update-icon-cache deb misc optional arch=any
 libgail-3-0 deb libs optional arch=any
 libgail-3-dev deb libdevel optional arch=any
 libgail-3-doc deb doc optional arch=all
 libgtk-3-0 deb libs optional arch=any
 libgtk-3-0-udeb udeb debian-installer optional arch=any profile=!noudeb
 libgtk-3-bin deb misc optional arch=any
 libgtk-3-common deb misc optional arch=all
 libgtk-3-dev deb libdevel optional arch=any
 libgtk-3-doc deb doc optional arch=all
Checksums-Sha1:
 6a3109d155f12a977b0f810e02ae061cf21c2f7b 21395764 gtk+3.0_3.24.27.orig.tar.xz
 61c26061e187c72938496f0e1c617ff4337230bf 1341220 gtk+3.0_3.24.27-1pureos4.debian.tar.xz
Checksums-Sha256:
 f71c067570339f9f8efac7bb87717a2c52279cb50223fb8b5ba7085930757a26 21395764 gtk+3.0_3.24.27.orig.tar.xz
 ccb1a84c8891c441b460a6ae26adb4b8438ce484e259acd63b5ec5536079c492 1341220 gtk+3.0_3.24.27-1pureos4.debian.tar.xz
Files:
 99db21f0a162a989ec629090d4827e80 21395764 gtk+3.0_3.24.27.orig.tar.xz
 78bf54f1add61a6379f192f266999819 1341220 gtk+3.0_3.24.27-1pureos4.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQGzBAEBCgAdFiEEjQq0XWCFJ0hT17a/HLsjRafwJ0kFAmEWoF4ACgkQHLsjRafw
J0kxuAv/YB1EIbcM8PLv8L+w2krNTyq+WntJ3RX9+D4qda52aZcr/MumYozSL+V0
gI1LC8H43tJUDL/r75yLkF52l3siAFoi5e0luwMXtOVt7f4vDOQLSgLYKcg0MXa0
Jpf7hU0ErYHcQ76JhqHbDX29ZWnml/MXePpf0X0Nn07Sk/szx5XcIcixxtkbL7Ya
78B+vF3uqBn4Lj0FIgFDHj3jzrIwuS5ptum2+5HYo6prf+T2lOqp1MwKvoH8CTP8
091bhskwfrnp1RHEs4zuL8bzXRaq2/jJ9mpbh6wCNRBi9M2/ey/YVnEq0P/6S5sZ
UK66d9EifTafB2nhFqQMai5ggiI30r8QSvm3KdNyyMp06cki2oO3/2CkISF69fNR
JKDWRer96DnrHbNjNhcxMgVUJ4QQybH4mOWqGaoZL68hcL99YZjCXqlductqHQzo
OrryAh+7NwxFhM2dDOAXadqtAWIdHzH1ywgQMwyQYK4u5N5Qoa7yIzNpoxa/BLqr
WodrtZfq
=Oiw5
-----END PGP SIGNATURE-----
