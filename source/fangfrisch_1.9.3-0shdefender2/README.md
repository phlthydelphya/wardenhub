# Source for fangfrisch 1.9.3-0shdefender2

This is the complete source for `fangfrisch_1.9.3-0shdefender2_all.deb` in this APT repository.
SHA-256 of that package:

```
af7fadf87dd077a821dfd986a37adfe988345b9d2f0b67e0ed071df9c052b939
```

fangfrisch is written by Ralph Seichter and licensed under GPL-3.0-or-later. Our packaging has the
same licence. The full licence text is `LICENSE` in the upstream archive.

| File | What it is |
|---|---|
| `fangfrisch_1.9.3.orig.tar.gz` | upstream release, unchanged, from [PyPI](https://pypi.org/project/fangfrisch/1.9.3/) |
| `fangfrisch_1.9.3-0shdefender2.debian.tar.xz` | our packaging, with one patch |
| `fangfrisch_1.9.3-0shdefender2.dsc` | Debian source description, not signed |
| `build.sh`, `VERSION` | our build script, and the upstream address and checksum it uses |
| `fangfrisch_1.9.3-0shdefender2_amd64.buildinfo` | versions of every tool in the original build |
| `SHA256SUMS` | checksums of the files above |

## What we changed

The patch changes one line of `pyproject.toml`: the licence is written in the older form that
Ubuntu 24.04's setuptools accepts. The program's Python files are unchanged. The packaging adds a
configuration with only URLhaus on, a systemd service and timer, and install and removal scripts.

## Build it

On Ubuntu 24.04, in this folder:

```
sha256sum -c SHA256SUMS
sudo apt-get install build-essential debhelper dh-python python3-all python3-setuptools \
  pybuild-plugin-pyproject python3-requests python3-sqlalchemy
dpkg-source -x fangfrisch_1.9.3-0shdefender2.dsc src
cd src
dpkg-buildpackage -us -uc -b
sha256sum ../fangfrisch_1.9.3-0shdefender2_all.deb
```

On 2026-12-24 this gave the same SHA-256 as the published package.

To use `build.sh` instead, which needs Docker, first run
`tar -xf fangfrisch_1.9.3-0shdefender2.debian.tar.xz` in this folder.
