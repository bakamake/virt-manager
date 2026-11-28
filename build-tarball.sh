#!/usr/bin/env bash
set -euo pipefail

source_dir=$(cd -- "$(dirname -- "$0")" && pwd)
work=$(mktemp -d "$source_dir/.build-tarball.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT

meson setup "$work/build" "$source_dir" --prefix=/usr -Dtests=disabled -Dcompile-schemas=false -Dupdate-icon-cache=false
meson compile -C "$work/build"
DESTDIR="$work/stage" meson install -C "$work/build"
glib-compile-schemas "$work/stage/usr/share/glib-2.0/schemas"
version=$(meson introspect "$work/build" --projectinfo | python3 -c 'import json,sys; print(json.load(sys.stdin)["version"])')
"$work/stage/usr/bin/virt-manager" --version
mkdir -p "$source_dir/dist"
tar -C "$work/stage/usr" -cJf "$source_dir/dist/virt-manager-${version}-x86_64.tar.xz" bin share
printf '%s\n' "$source_dir/dist/virt-manager-${version}-x86_64.tar.xz"
