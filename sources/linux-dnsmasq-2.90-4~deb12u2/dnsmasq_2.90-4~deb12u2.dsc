-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: dnsmasq
Binary: dnsmasq, dnsmasq-base, dnsmasq-base-lua, dnsmasq-utils
Architecture: any all
Version: 2.90-4~deb12u2
Maintainer: Simon Kelley <simon@thekelleys.org.uk>
Uploaders: Sven Geuer <debmaint@g-e-u-e-r.de>
Homepage: https://www.thekelleys.org.uk/dnsmasq/doc.html
Standards-Version: 4.7.0
Vcs-Browser: https://thekelleys.org.uk/gitweb/?p=dnsmasq-debian.git
Vcs-Git: https://thekelleys.org.uk/git/dnsmasq-debian.git
Testsuite: autopkgtest
Testsuite-Triggers: bind9, bind9-dnsutils
Build-Depends: dh-exec, gettext, libnetfilter-conntrack-dev [linux-any], libidn2-dev, libdbus-1-dev (>= 0.61), libgmp-dev, nettle-dev (>= 2.4-3), libbsd-dev [kfreebsd-any], liblua5.4-dev, dh-runit, debhelper-compat (= 13), pkgconf, libnftables-dev
Package-List:
 dnsmasq deb net optional arch=all
 dnsmasq-base deb net optional arch=any
 dnsmasq-base-lua deb net optional arch=any
 dnsmasq-utils deb net optional arch=linux-any
Checksums-Sha1:
 864374a3e573d4997753b34290d50072463570c9 570672 dnsmasq_2.90.orig.tar.xz
 dc4733c034ac77c6bc8dfa058652866f360731a8 34396 dnsmasq_2.90-4~deb12u2.debian.tar.xz
Checksums-Sha256:
 8e50309bd837bfec9649a812e066c09b6988b73d749b7d293c06c57d46a109e4 570672 dnsmasq_2.90.orig.tar.xz
 f30e80854745f495b6c1de09502b50c3a5fb4d078b6e651970bf46220de84648 34396 dnsmasq_2.90-4~deb12u2.debian.tar.xz
Files:
 58b511a118301b8fe4e89f9734957937 570672 dnsmasq_2.90.orig.tar.xz
 c5b17d3c1d8fbf27855b70aa20d7ad37 34396 dnsmasq_2.90-4~deb12u2.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQJDBAEBCgAtFiEEPfXoqkP8n9/QhvGVrfUO2vit1YUFAmn4gFEPHHNnZUBkZWJp
YW4ub3JnAAoJEK31Dtr4rdWFVcIQANGKxxsDEbOCejc+3vymqcfveYh+0oskeKmT
9aFkUTDoAgWGmOBi4E+Ge0V1i8vTVxuq7fYn+91jBaOTRXKNJc8ODrEWHQWwd2ha
E0f0fCayMojwcVGoYyadOCGycWQTzRXjWz7TO6r1uQFqQcMAje4JaoQuY818LHqG
vc2gj4CeRKHJQ7GMgxxTt1z06vo8eJ6lLGvxYfSY46wlQAaFPadkong/c65PaL0a
opMRBLghx7J44pzPLKB8JgbsGZJ5hmeA+FdJUf2a2RB+SR+WlbGGhYAvSqAXf1ND
ps/0oyETAo5PZp9b/NQSbGpVu0HNec+fBZ3tkGKey3AtNisfnH5L564feuIdPkj+
lSBD1G1j5bDtLH0tzvrTVxYTpa6w533WjBbsDgpjLzhd0WS2FLfWL5y9Ax5JfjnZ
JOxzjbjkqX0ZKn/fF7TfgP5WwEokfvZkxq3KxbiQM+09MSKkrsbbc9Nz49/BIFXD
zvqi0EE5aiYE5ZsvWztOxm1DQWq1dX8k90pcII6QEwzlsigxXrzaabQEqGvaIl56
kWhyc3hVsCSwFPgx6d62dhDA7gdATjUXuelpDvBlgDxSK0Pa1IMd9ITfpUOT0llQ
tnAbkCjNejZnSHlclMlGcgMtwu3KIwvyyeYU3ZL+W5b0o13dCQnabBSohKoFXiHZ
o/7ZNpkM
=OkdJ
-----END PGP SIGNATURE-----
