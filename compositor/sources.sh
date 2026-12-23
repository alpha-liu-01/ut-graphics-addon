#!/bin/bash
# Packs the source of the GPL and LGPL libraries that compositor/build.sh has built, for a release: each project as it was
# fetched, at the commits in releases/*.lock. The changes to them are this repository's own patches, which go along with
# the build scripts. Run build.sh first; it fills the cache this reads.
#
# Usage: compositor/sources.sh VERSION   ->   out/ut-graphics-addon-VERSION-sources.tar.xz
set -euo pipefail
VERSION=${1:?usage: sources.sh VERSION}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
CACHE=$ROOT/out/cache
NAME=ut-graphics-addon-$VERSION-sources
D=$ROOT/out/$NAME
umask 022
[ ! -e "$D" ] || rm -r "$ROOT/out/ut-graphics-addon-$VERSION-sources"
mkdir "$D"
cp "$CACHE"/mir-1.8.3.tar.gz "$CACHE"/xwayland_23.2.6* "$D/"
sort -u "$ROOT"/compositor/releases/*.lock | while read -r kind c commit _; do
	[ "$kind" = source ] || continue
	if [ -d "$CACHE/$c.git" ] && [ "$c" != lomiri-system-settings ]; then
		git -C "$CACHE/$c.git" archive --format=tar.gz --prefix="$c-$commit/" -o "$D/$c-$commit.tar.gz" "$commit"
	fi
done
git -C "$ROOT" archive --format=tar.gz --prefix="ut-graphics-addon-$VERSION/" -o "$D/ut-graphics-addon-$VERSION.tar.gz" HEAD
cat >"$D/README" <<END
Source of the GPL and LGPL parts of ut-graphics-addon $VERSION.

mir-1.8.3.tar.gz, mir1-*          Mir's server library: Canonical's source, and UBports' packaging with its patches
mir-android2-platform-*, qtmir-*, qtubuntu-*   UBports' projects, at the commit in the name
xwayland_*                        Xwayland, Ubuntu's source package (MIT/X11)
ut-graphics-addon-$VERSION.tar.gz   our patches (compositor/patches/) and the scripts that apply them and build

The other GPL files (a page of System Settings, two files of Lomiri, one of lxc-android-config) are text, so the addon itself
has their source.
END
tar -C "$ROOT/out" --sort=name --owner=0 --group=0 --numeric-owner --mtime="@$(git -C "$ROOT" log -1 --format=%ct)" -cf - "$NAME" |
	xz -T4 --block-size=16MiB -6 >"$ROOT/out/$NAME.tar.xz"
(cd "$ROOT/out" && sha256sum "$NAME.tar.xz" | tee "$NAME.tar.xz.sha256")
