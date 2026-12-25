# Warden Hub APT repository

This repository serves the signed APT repository for Warden Hub, an endpoint
protection agent for Ubuntu with a GNOME app. Warden Hub's own source code is not
published here.

Current release: 0.3.6. To install, download
[`wardenhub-archive_3_all.deb`](https://phlthydelphya.github.io/wardenhub/wardenhub-archive_3_all.deb)
and open it in App Center. It adds this repository and installs the rest.

## Signing key

Every release is signed by the Warden Hub archive key:

```
2DAE 5E5A 362C D0C5 B3AD  8C1E A273 13B6 E496 8A04
```

ed25519, sign only, expires 2029-11-17. The `wardenhub-archive` package installs
this key, the sources entry and the update origin. Do not trust a repository that
is signed by any other key.

## Source code

`fangfrisch_1.9.3-0shdefender2_all.deb` is our build of
[fangfrisch](https://github.com/rseichter/fangfrisch) by Ralph Seichter, licensed under
GPL-3.0-or-later. Its complete source, with our packaging and build steps, is in
[`source/fangfrisch_1.9.3-0shdefender2`](https://github.com/phlthydelphya/wardenhub/tree/main/source/fangfrisch_1.9.3-0shdefender2).

`tetragon_1.7.1+shd1_amd64.deb` holds [Tetragon](https://github.com/cilium/tetragon) 1.7.1 as its authors
released it. We distribute its eBPF programs under GPL-2.0. The source is in
[`source/tetragon_1.7.1+shd1`](https://github.com/phlthydelphya/wardenhub/tree/main/source/tetragon_1.7.1%2Bshd1).
