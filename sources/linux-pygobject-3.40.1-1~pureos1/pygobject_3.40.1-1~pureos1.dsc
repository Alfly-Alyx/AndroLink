-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: pygobject
Binary: python3-gi, python3-gi-dbg, python-gi-dev, python3-gi-cairo
Architecture: any
Version: 3.40.1-1~pureos1
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Iain Lane <laney@debian.org>, Jeremy Bicha <jbicha@debian.org>, Laurent Bigonville <bigon@debian.org>, Sebastien Bacher <seb128@debian.org>
Homepage: https://wiki.gnome.org/Projects/PyGObject
Standards-Version: 4.5.1
Vcs-Browser: https://salsa.debian.org/gnome-team/pygobject
Vcs-Git: https://salsa.debian.org/gnome-team/pygobject.git
Testsuite: autopkgtest
Testsuite-Triggers: build-essential, gir1.2-glib-2.0, python3-all, python3-all-dbg, python3-all-dev, python3-dev
Build-Depends: at-spi2-core <!nocheck>, autoconf-archive, dbus (>= 1.8) <!nocheck>, debhelper-compat (= 12), dh-exec, dh-python, dpkg-dev (>= 1.16.1~), gir1.2-gtk-3.0 <!nocheck>, gnome-pkg-tools (>= 0.10), gobject-introspection (>= 1.62.0-4~), libcairo2-dev, libffi-dev (>= 3.3), libgirepository1.0-dev (>= 1.62.0-4~), libglib2.0-dev (>= 2.56.0), locales <!nocheck>, python3-all-dbg, python3-all-dev, python3-cairo-dev (>= 1.16.0), python3-flake8 <!nocheck>, python3-pytest <!nocheck>, python3-setuptools, xauth <!nocheck>, xvfb <!nocheck>
Package-List:
 python-gi-dev deb python optional arch=any
 python3-gi deb python optional arch=any
 python3-gi-cairo deb python optional arch=any
 python3-gi-dbg deb debug optional arch=any
Checksums-Sha1:
 2c12bc5732a38b055bcc2bcdeefdc8663380f3c9 556104 pygobject_3.40.1.orig.tar.xz
 cc005db463c0328c66a452657b049ee693b69186 22468 pygobject_3.40.1-1~pureos1.debian.tar.xz
Checksums-Sha256:
 00c6d591f4cb40c335ab1fd3e8c17869ba15cfda54416fe363290af766790035 556104 pygobject_3.40.1.orig.tar.xz
 f756ac7ee642fbe1463bdf3e9b6cb796838eb8d104d769066554566977b04598 22468 pygobject_3.40.1-1~pureos1.debian.tar.xz
Files:
 f27e0a2d1526df57c89624cdebbd69e0 556104 pygobject_3.40.1.orig.tar.xz
 91000301992339e0243b35c0125c4e11 22468 pygobject_3.40.1-1~pureos1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQGzBAEBCgAdFiEEjQq0XWCFJ0hT17a/HLsjRafwJ0kFAmDysPwACgkQHLsjRafw
J0n98Av/V9vYoB5WXvddQ0aGkaBovPcurYV4rK3GcCra/fcWfxf5OEcWIoABjAAV
63HnarwPoDJLldfzsK0SKIJU12zy56R+iVLjMaKpwdp0tDBI0AeSujlflQoODLbH
lAkXD6185+O2N6yWksCEsrrPxwau0GdAdOILwoE+D9cGwwo11sB+5V8yEDBG+rOA
QBcKHh3dPT/DAKbw4wn4XQQDMJH6m3x3fe0J6x4eThUbHOGgxag2vMGNiK+a1hb/
neVnSiWuR2PRtJkAT1vLHxSceZ0lzdlNQvtA261TWIiH5FQy2765ffLt+gmpgLGo
0c1+M4Y8WZBqfSlGjQMoH+fa4l7pYi/Hvhdwmv4F+k5KYrsNnc4j6WYDs9wRQb4f
6L55l49P7JINN++lJnLVgmAowuuBGvDPDq5RgDgrD/Zh7WsIlmYa/tM8IUps166N
MDLXJ281XUm05uaak5hHKtzF7WgyPrBuwTKqFjLV4RlqSiWBHO0J60bzl7AjzFgM
YEtn3Ci+
=6jDV
-----END PGP SIGNATURE-----
