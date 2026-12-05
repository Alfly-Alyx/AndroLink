-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: gtk+3.0
Binary: libgtk-3-0, libgtk-3-0-udeb, libgtk-3-common, libgtk-3-bin, libgtk-3-dev, libgtk-3-doc, gtk-3-examples, gir1.2-gtk-3.0, gtk-update-icon-cache, libgail-3-0, libgail-3-dev, libgail-3-doc
Architecture: any all
Version: 3.24.38-2~deb12u3pureos3
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Simon McVittie <smcv@debian.org>, Dmitry Shachnev <mitya57@debian.org>
Homepage: https://www.gtk.org/
Standards-Version: 4.6.2
Vcs-Browser: https://salsa.debian.org/gnome-team/gtk3
Vcs-Git: https://salsa.debian.org/gnome-team/gtk3.git -b debian/bookworm
Testsuite: autopkgtest
Testsuite-Triggers: adwaita-icon-theme-full, at-spi2-core, build-essential, dbus-daemon, gnome-desktop-testing, librsvg2-common, python3-gi, xauth, xvfb
Build-Depends: adwaita-icon-theme-full <!nocheck>, at-spi2-core <!nocheck>, dbus-daemon <!nocheck>, debhelper-compat (= 13), dh-sequence-gir, docbook-xml <!nodoc>, docbook-xsl <!nodoc>, fonts-cantarell <!nocheck>, fonts-dejavu-core <!nocheck>, gnome-pkg-tools (>= 0.11), gobject-introspection (>= 1.41.3), gsettings-desktop-schemas <!nocheck>, libatk-bridge2.0-dev (>= 2.15.1), libatk1.0-dev (>= 2.35.1), libcairo2-dev (>= 1.14.0), libcolord-dev (>= 0.1.9), libcups2-dev (>= 1.7), libegl1-mesa-dev [linux-any], libepoxy-dev (>= 1.4), libfontconfig-dev, libfreetype-dev (>= 2.7.1), libfribidi-dev (>= 0.19.7), libgdk-pixbuf-2.0-dev (>= 2.40.0), libgirepository1.0-dev (>= 1.39.0), libglib2.0-dev (>= 2.57.2), libharfbuzz-dev (>= 2.2.0), libjson-glib-dev:native, libpango1.0-dev (>= 1.44.0), librsvg2-common [amd64 arm64 armel armhf i386 mips64el mipsel ppc64el s390x powerpc ppc64 riscv64 sparc64] <!nocheck>, libwayland-dev (>= 1.14.91) [linux-any], libx11-dev, libxcomposite-dev, libxcursor-dev, libxdamage-dev, libxext-dev, libxfixes-dev, libxi-dev, libxinerama-dev, libxkbcommon-dev (>= 0.2.0), libxkbfile-dev, libxml2-utils, libxrandr-dev (>= 2:1.5.0), meson (>= 0.60.0), ninja-build, pkg-config, sassc, wayland-protocols (>= 1.17) [linux-any], xauth <!nocheck>, xsltproc <!nodoc>, xvfb <!nocheck>
Build-Depends-Indep: gtk-doc-tools (>= 1.20) <!nodoc>, libatk1.0-doc <!nodoc>, libcairo2-doc <!nodoc>, libglib2.0-doc <!nodoc>, libpango1.0-doc <!nodoc>
Package-List:
 gir1.2-gtk-3.0 deb introspection optional arch=any
 gtk-3-examples deb x11 optional arch=any
 gtk-update-icon-cache deb misc optional arch=any
 libgail-3-0 deb libs optional arch=any
 libgail-3-dev deb libdevel optional arch=any
 libgail-3-doc deb doc optional arch=all profile=!nodoc
 libgtk-3-0 deb libs optional arch=any
 libgtk-3-0-udeb udeb debian-installer optional arch=any profile=!noudeb
 libgtk-3-bin deb misc optional arch=any
 libgtk-3-common deb misc optional arch=all
 libgtk-3-dev deb libdevel optional arch=any
 libgtk-3-doc deb doc optional arch=all profile=!nodoc
Checksums-Sha1:
 f5ace71fe1e31c11031d46a10541653757003d00 12398104 gtk+3.0_3.24.38.orig.tar.xz
 b91388a163661fb43bde3e11571cc64b731cc016 490172 gtk+3.0_3.24.38-2~deb12u3pureos3.debian.tar.xz
Checksums-Sha256:
 ce11decf018b25bdd8505544a4f87242854ec88be054d9ade5f3a20444dd8ee7 12398104 gtk+3.0_3.24.38.orig.tar.xz
 f1c4a0448be6072e9853210bc3a2394ca58e949afc9eaaaf7133091d9ece27be 490172 gtk+3.0_3.24.38-2~deb12u3pureos3.debian.tar.xz
Files:
 7ed2f5914683ebd515da22f5784389f4 12398104 gtk+3.0_3.24.38.orig.tar.xz
 35d60c34dc3484915ae35865c0c00c6b 490172 gtk+3.0_3.24.38-2~deb12u3pureos3.debian.tar.xz


-----BEGIN PGP SIGNATURE-----

iQJTBAEBCgA9FiEEIt2frgBqEUNYNmF86PI1zzvbw/8FAmnKLuYfHHNlYmFzdGlh
bi5rcnp5c3prb3dpYWtAcHVyaS5zbQAKCRDo8jXPO9vD/1WID/9cZYT10Tlv1qNa
Ei8IbNH26GSrRR2DfBsxk1Hw0JPE0bbmPFGrq0Bs7i/U0J7UOlLs7vE+hizz6qFK
UfE1AvaK1K/h0h8UsAYHXfLbzV67VyPPhUp6sHHllekT/XaFYwHZZwRE0TE98SZK
7medInerFMxvwDFgq9NGErDe4eBM1jsZ1UgK77edmQlQqu+aT/tyU6NFZo9GDZXk
Nzry1g9v7YMmWTgX/yDpFDiCt12Fqrlc/NVUjPIIolwKVCQTa6p/F7qU7oO9Wlhs
ptDmh2Bgq3M/saS1QPQsqC5m7nvqIAu4QKmaBtADM7SkBx1NMRoaPDhHICoihA7k
XMLHSZuH3570tqe5W/K1f66iphjkFKNByumZ9xHEViPMSdONWPIC92C+Rw7tL+M5
CauEQkLHuau/yjUQIoT9LxQIALUZ6685JJ5zLiFcYkk+bQmtRong5JwkstY0S1T1
xk+NeolPKXyghWMKlS/f3HFCVl+7t3/hGZkhrhKPWiMsmx+6EKhbX1oIAN41Kd9l
f2CYilG0i3O+GcPxRCx4hqXqRme+COEoGqhx7v072HiQP+aN5BMeFUAc8LpCxoSk
F9MSE4irrK1OLA+dl62QZQSfOstzOf2bjcwllzGeBpAg7wAdIcE5TkxKe7JdxG2k
5TRbsKJ3hl3D4RXeh2/FEXwwdmp5iA==
=BCjk
-----END PGP SIGNATURE-----
