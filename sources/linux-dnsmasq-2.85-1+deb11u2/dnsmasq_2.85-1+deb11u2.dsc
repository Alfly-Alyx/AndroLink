-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: dnsmasq
Binary: dnsmasq, dnsmasq-base, dnsmasq-base-lua, dnsmasq-utils
Architecture: any all
Version: 2.85-1+deb11u2
Maintainer: Simon Kelley <simon@thekelleys.org.uk>
Homepage: http://www.thekelleys.org.uk/dnsmasq/doc.html
Standards-Version: 3.9.8
Vcs-Browser: http://thekelleys.org.uk/gitweb/?p=dnsmasq.git
Vcs-Git: http://thekelleys.org.uk/git/dnsmasq.git
Testsuite: autopkgtest
Testsuite-Triggers: bind9, bind9-dnsutils, ifupdown, iproute2, isc-dhcp-client, procps, tshark, wireshark-common
Build-Depends: gettext, libnetfilter-conntrack-dev [linux-any], libidn2-dev, libdbus-1-dev (>= 0.61), libgmp-dev, nettle-dev (>= 2.4-3), libbsd-dev [kfreebsd-any], liblua5.2-dev, dh-runit, debhelper-compat (= 10), pkg-config
Package-List:
 dnsmasq deb net optional arch=all
 dnsmasq-base deb net optional arch=any
 dnsmasq-base-lua deb net optional arch=any
 dnsmasq-utils deb net optional arch=linux-any
Checksums-Sha1:
 3c69e8a26b859243bc83850fee3d6ac00f10fe41 747392 dnsmasq_2.85.orig.tar.gz
 ed96f3de3b4d382acef03124d6db4b16f1460628 48312 dnsmasq_2.85-1+deb11u2.debian.tar.xz
Checksums-Sha256:
 1ce37015ffa8abd55aeaf6183bd3ed72627f503c2f6cd9b38639df2af5b1796f 747392 dnsmasq_2.85.orig.tar.gz
 0eca19c16b379f3f4ebd44d27526d0ca36498b4a4c8d1d491907286b68192a0d 48312 dnsmasq_2.85-1+deb11u2.debian.tar.xz
Files:
 1517b24d29d68f0e3190562f31139b13 747392 dnsmasq_2.85.orig.tar.gz
 5ca9464e8cc7a6cd2fb23fca275537b7 48312 dnsmasq_2.85-1+deb11u2.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQJHBAEBCgAxFiEE0Kl7ndbut+9n4bYs5yXoeRRgAhYFAmopMCsTHGFybmF1ZHJA
ZGViaWFuLm9yZwAKCRDnJeh5FGACFjP4D/98FC0r9Af1ovK6PsZY+c7V3odpB6pf
WD9VaXstsSNlQCEQapfLZ0t0Lx1RONRss4P+wz/DiS3xIQr4bc3PTIDYEdxehZkV
BgM8T6evxrme4koL6N9+Drl/wNTyS0WlGcydQwQnzuBjryO0ZuB0E8zJ1VZ/y9tV
oKfxvNAR9gjGV5ITZRKqdRliFEcK/X7faBIti3MRF7BU9eBBqA0tg8KvYyzng0Aw
gpdMslGMI491t5Lx8mzup84mH/SzPs6sGtm7xbeL33pul9cUWhKgV2Xkl2prbR+n
aBiLNCq9L4/N0Ab0ue9xxP3NAOuU2Jzqzvf1b/N0aP+5l+THs1BxcippiWqrYN8A
mFP8rlybdnkubcSK0gk6upQtmyJIiWLIAYoqyg5OnaXOwl4vCK6KN+f1CPmQOTJG
fYttSTXf+dAB7Sx7l2axUwHM0FPzCch3uNtQOq94UZ19mjPuDunTKO/iOyR4UfAz
yN+tqaJS8ZcLpynXC4yFh+AOSXLXcm9EdKCPFGbxf8hAwwSAPmAb+uiOuODACH0i
Wz+LTb/PcvLbctdi123N37CV9ZwMvvQqmvahagvhBMgCRG/OQIcGYxm/4mbj7d0k
EtNzHGB3xr5Tv6e++6FGlTR4NE8+pRBrDyCt9/qJIK6AzJqy6dhZhzVHtC8CsBOY
K9GYcwFlhiDvrg==
=RbDk
-----END PGP SIGNATURE-----
