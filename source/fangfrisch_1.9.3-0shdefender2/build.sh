#!/usr/bin/env bash
# Build the fangfrisch .deb from the pinned PyPI sdist inside ubuntu:24.04.
# Output: packaging/fangfrisch/dist/*.deb. The sdist is downloaded into its own
# empty directory and verified against VERSION before anything is unpacked.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
image=${SHDEFENDER_BUILD_IMAGE:-ubuntu:24.04}
version=$(sed -n 's/^version=//p' "$here/VERSION")
sdist_sha256=$(sed -n 's/^sdist_sha256=//p' "$here/VERSION")
sdist_url=$(sed -n 's/^sdist_url=//p' "$here/VERSION")
[ -n "$version" ] && [ -n "$sdist_sha256" ] && [ -n "$sdist_url" ] || { echo "VERSION is incomplete" >&2; exit 1; }

build="$here/build"
if [ -d "$build" ] && ! rm -rf "$build" 2>/dev/null; then
  docker run --rm -v "$build:/b" "$image" rm -rf /b/src /b/dl
  rm -rf "$build"
fi
rm -rf "$here/dist"
mkdir -p "$build/dl" "$build/src" "$here/dist"

tarball="$build/dl/fangfrisch_${version}.orig.tar.gz"
curl -fsSL "$sdist_url" -o "$tarball"
echo "$sdist_sha256  $tarball" | sha256sum -c -

tar -xzf "$tarball" -C "$build/src" --strip-components=1
cp -r "$here/debian" "$build/src/debian"
cp "$tarball" "$build/fangfrisch_${version}.orig.tar.gz"

docker run --rm \
  -v "$build:/build" \
  -v "$here/dist:/dist" \
  -e DEBIAN_FRONTEND=noninteractive \
  -w /build/src \
  "$image" bash -euo pipefail -c '
    apt-get update -qq
    apt-get install -y -qq --no-install-recommends \
      build-essential debhelper dh-python python3-all python3-setuptools \
      pybuild-plugin-pyproject python3-requests python3-sqlalchemy lintian >/dev/null
    dpkg-buildpackage -us -uc -b
    cp ../*.deb /dist/
    lintian --fail-on error ../*.changes | tee /dist/lintian.txt
    uid=$(stat -c %u /dist); gid=$(stat -c %g /dist)
    chmod -R u+w /build
    chown -R "$uid:$gid" /build /dist
  '
ls -l "$here/dist"
