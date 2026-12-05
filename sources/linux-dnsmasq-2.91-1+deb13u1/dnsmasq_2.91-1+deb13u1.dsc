-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: dnsmasq
Binary: dnsmasq, dnsmasq-base, dnsmasq-base-lua, dnsmasq-utils
Architecture: any all
Version: 2.91-1+deb13u1
Maintainer: Simon Kelley <simon@thekelleys.org.uk>
Uploaders: Sven Geuer <sge@debian.org>
Homepage: https://www.thekelleys.org.uk/dnsmasq/doc.html
Standards-Version: 4.7.2
Vcs-Browser: https://thekelleys.org.uk/gitweb/?p=dnsmasq-debian.git
Vcs-Git: https://thekelleys.org.uk/git/dnsmasq-debian.git
Testsuite: autopkgtest
Testsuite-Triggers: bind9, bind9-dnsutils, ifupdown, postfix, resolvconf
Build-Depends: dh-exec, gettext, libnetfilter-conntrack-dev [linux-any], libidn2-dev, libdbus-1-dev (>= 0.61), libgmp-dev, nettle-dev (>= 2.4-3), libbsd-dev [kfreebsd-any], liblua5.4-dev, dh-runit, debhelper-compat (= 13), pkgconf, libnftables-dev
Package-List:
 dnsmasq deb net optional arch=all
 dnsmasq-base deb net optional arch=any
 dnsmasq-base-lua deb net optional arch=any
 dnsmasq-utils deb net optional arch=linux-any
Checksums-Sha1:
 f4860fd0218487a552427db55858efae5048bd61 850169 dnsmasq_2.91.orig.tar.gz
 6b2f5532c39c60150bbf918bad09f0817691a637 36880 dnsmasq_2.91-1+deb13u1.debian.tar.xz
Checksums-Sha256:
 2d26a048df452b3cfa7ba05efbbcdb19b12fe7a0388761eb5d00938624bd76c8 850169 dnsmasq_2.91.orig.tar.gz
 df1bda70a33f15cc1cc028c640311a61b9c2b1dc6ab9f412c923359f90d1f6dc 36880 dnsmasq_2.91-1+deb13u1.debian.tar.xz
Files:
 66e227a971ec29299f18274251440571 850169 dnsmasq_2.91.orig.tar.gz
 285a883eb799c259378dedd92d88dd8e 36880 dnsmasq_2.91-1+deb13u1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQJDBAEBCgAtFiEEPfXoqkP8n9/QhvGVrfUO2vit1YUFAmn4gKIPHHNnZUBkZWJp
YW4ub3JnAAoJEK31Dtr4rdWFCNwP/0SFBJ79R9TTlzgyFgRKEz7O5bLIIaSWOTcP
11lU/2tHgpPI5S3nQpyd2Ifu6xaYgHY1Bca4EmFYim6CYsycK3aiZ3XLGV+Mvsgf
UYn8wfptEMMmr0mzRjC+eJbZLkFLhTc7UxhbTXYbPM0zYQ2kaCEyoTpan9XqIDRo
Psfqkre0QI7Gsd4WjYao/EGDkNhA0CFWu4pbiwTiTGDQupnmpmNtnSAMf857FEMo
4fJYFglZw1mE19WhzOHzQKygTq5kXck0kJYmK1UNwNlFWGpOKol9ztDeeoo7/g51
yNlRDoyNV6dTHSn5IygAxoCUWGF4bMfbKgoo0mpAiSUT5aWMZefRzOJJLsp0l+XL
sMGnPO6PYBL8cMyirA2g+pZBI9fB/O/5dE0AvcB9qbLi6Vm6gXVxK2a5/e5y/RYE
ZTvHbzSFy/OZ0WRcnlnL80WBR892eAF128zyvLdGYefzyiVuJPnFA0028RfCA35v
RQrAtJH3RHEITlXr8E7j2N225SCVuGJxGIk6s2gDN5/FMzPJ26KigyBVTN9tqKfS
YAQn3YRtv3uPoLmLYpW2n1rrbFSHXM973JqH5IJ9d6q5GX3kAvnjQH8HLPXKsl8B
/cWyjJg6sv0X/62r2YgXTUPcYFUnv6BLUeaAQ0XmO9lN1xWrj2XWrAPJuLjIrOYg
RbYnqzxb
=GWEj
-----END PGP SIGNATURE-----
