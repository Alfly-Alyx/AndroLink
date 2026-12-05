-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: python-cryptography
Binary: python3-cryptography, python-cryptography-doc
Architecture: any all
Version: 43.0.0-3+deb13u1
Maintainer: Debian Python Team <team+python@tracker.debian.org>
Uploaders: Jérémy Lal <kapouer@melix.org>, Andrey Rakhmatullin <wrar@debian.org>
Homepage: https://cryptography.io/
Standards-Version: 4.7.2
Vcs-Browser: https://salsa.debian.org/python-team/packages/python-cryptography
Vcs-Git: https://salsa.debian.org/python-team/packages/python-cryptography.git
Testsuite: autopkgtest-pkg-pybuild
Build-Depends: cargo, debhelper-compat (= 13), dh-sequence-python3, librust-asn1-0.20-dev, librust-cc-1-dev (>= 1.1.6~), librust-cfg-if-dev, librust-foreign-types-0.3-dev, librust-foreign-types-shared-0.1-dev, librust-once-cell-dev, librust-openssl-dev (>= 0.10.64~), librust-openssl-sys-dev (>= 0.9.101~), librust-pem-3.0-dev, librust-pyo3-0.22+default-dev, librust-pyo3-0.22-dev, librust-self-cell-dev, libssl-dev, pybuild-plugin-pyproject, python3-all-dev, python3-bcrypt <!nocheck>, python3-certifi <!nocheck>, python3-cffi, python3-cryptography-vectors (<< 43.0.1~) <!nocheck>, python3-cryptography-vectors (>= 43.0.0~) <!nocheck>, python3-maturin, python3-pretend <!nocheck>, python3-pytest <!nocheck>, python3-pytest-benchmark <!nocheck>, python3-setuptools
Build-Depends-Indep: dh-sequence-sphinxdoc <!nodoc>, python3-doc <!nodoc>, python3-sphinx <!nodoc>, python3-sphinx-rtd-theme <!nodoc>
Package-List:
 python-cryptography-doc deb doc optional arch=all profile=!nodoc profile:v1=!nodoc
 python3-cryptography deb python optional arch=any
Checksums-Sha1:
 37140feca2c57d271d51d11ef827e3875547c62e 686873 python-cryptography_43.0.0.orig.tar.gz
 3841c69e4f369b2c971d58c59e31295e9875b48e 14732 python-cryptography_43.0.0-3+deb13u1.debian.tar.xz
Checksums-Sha256:
 b88075ada2d51aa9f18283532c9f60e72170041bba88d7f37e49cbb10275299e 686873 python-cryptography_43.0.0.orig.tar.gz
 d87dee5c6d424f6d21ef1692f8b18fd1237134ba4af8216f0e72787b43b55d1e 14732 python-cryptography_43.0.0-3+deb13u1.debian.tar.xz
Files:
 86f9bf334cee96e745ef7106151b883d 686873 python-cryptography_43.0.0.orig.tar.gz
 44b0c1e4316f7c5ca66cc54185ebd95e 14732 python-cryptography_43.0.0-3+deb13u1.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQJHBAEBCgAxFiEE0Kl7ndbut+9n4bYs5yXoeRRgAhYFAmmqL5QTHGFybmF1ZHJA
ZGViaWFuLm9yZwAKCRDnJeh5FGACFqr4D/0ahOzkPf1X36z9n7oSE1AEy7eDGGWx
Fsk6NOriwWFX1xsFS2bmwUz3DPwJBljpXnNmSyS4Xuj8bqipORA0j9it2kZpbevo
x7gInlom1wl/Yalrv4u3Xim87SZj0rgqdkJbmgW/zCTIT507/WaBeLUpvK6eDj9A
TAJoLuPAcABxbK5uLxysnFHPefv/Um/XQjQxtduKO0YlkUELy3yfbb9yqiCgtQ8A
PIl1SrRtMBnW5AGE3eyGLj4pLhwHo44Sry1Pwc1QMzejcr8IkL3nz78xI7LWZHI5
JMAZqxW++5S3lKfplsnHiSQbnM1A07FhcQxxh21/zoWPPQodDw+MKlt2tMwaBbhR
p1hdd3AVRsH5PoM1ylm1VgUke2qzH/ycRdFcu6rMp0NngPtWmogWoEpOlKF6+Kcf
1Y7IRIkBffapdwbBy5+599/XYCkXSlzM7tzVnzrDAaEB2puFUL4Z9O8bRu0pJY5e
GMv3cMo8uRXGqLXaSG7tP6jzhu8WwDDSOKpxUNl/Kmz4lRuqGi2sUx8mMf8M0JLj
tIgjF7UtqoCptSI/3ngibXltw3I3pCEcpFtwKGMZIkMQEstlvhKmQZZV9Qc8nEtn
rg4yd1lF8qSl/hiOJcim8/iIAJbnZ9VIo7nbBr0I8Dx8ZnlaY9wtRYz/Pf2quqSO
3Ek8aJK1lOwA+w==
=Xo1C
-----END PGP SIGNATURE-----
