# Source for the eBPF programs in tetragon 1.7.1+shd1

This is the source for the 94 eBPF programs in `tetragon_1.7.1+shd1_amd64.deb` in this APT repository.
SHA-256 of that package:

```
0811f81ac24c132633eb7c76598a33949cde555a764b38d37d372a517a6d0319
```

## Licence

We distribute all 94 eBPF programs under **GPL-2.0**, until the next build of this package.

Upstream offers its eBPF code under GPL-2.0-only or BSD-2-Clause, "unless otherwise specified". Two
of the headers it uses, `bpf_ktime.h` and `bpf_elf.h`, are marked GPL-2.0 only. The copyright file
inside the package calls every program dual-licensed. The next build will correct that. The licence
text is `bpf/LICENSE.GPL-2.0` in the upstream archive.

The `tetragon` and `tetra` programs are Apache-2.0. Their source, with the modules they include, is
in the same archive.

## Files

| File | What it is |
|---|---|
| `tetragon-1.7.1.tar.gz` | upstream source, unchanged, from [the v1.7.1 tag](https://github.com/cilium/tetragon/tree/v1.7.1), commit `99ca93d98710b98a42551bf3c12613e32888885d` |
| `tetragon_1.7.1+shd1.packaging.tar.gz` | our packaging and build script, Apache-2.0 |
| `bpf-objects.sha256` | checksums of the 94 programs in the package |
| `SHA256SUMS` | checksums of the files above |

We changed nothing in Tetragon. Our package holds the programs from
[upstream's v1.7.1 release](https://github.com/cilium/tetragon/releases/tag/v1.7.1),
`tetragon-v1.7.1-amd64.tar.gz`, SHA-256
`2f36a7bbb2b3d77a011383a01c8f804fe7761d934a76ff2fdf99ebad6f3e89ae`.

## Build the eBPF programs

This needs Docker. It uses the compiler image that upstream names in its `Makefile`. The folder
inside the container matters, because the compiler writes it into the programs.

```
sha256sum -c SHA256SUMS
mkdir src
tar -xzf tetragon-1.7.1.tar.gz -C src --strip-components=1
docker run --rm -u "$(id -u)" \
  -v "$PWD/src:/go/src/github.com/cilium/tetragon" \
  -w /go/src/github.com/cilium/tetragon \
  quay.io/cilium/clang@sha256:e1c8ed0acd2e24ed05377f2861d8174af28e09bef3bbc79649c8eba165207df0 \
  make tetragon-bpf LOCAL_CLANG=1 TARGET_ARCH=amd64 JOBS=4
cd src/bpf/objs
sha256sum -c ../../../bpf-objects.sha256
```

On 2026-12-25 this gave 93 of the 94 programs exactly. The other, `bpf_fork_v310.o`, has the same
program code and differs in 43 bytes of its type information (`.BTF`), so the last command reports
it as failed.
