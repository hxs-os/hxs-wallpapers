#!/bin/sh

set -eu

# simple script to build a dist tarball
# run from project root

VERSION="$(cat VERSION)"

if [ -z "$VERSION" ]; then
    echo "! empty VERSION" >/dev/stderr
    exit 1
fi

DISTDIR="${1:-"hxs-wallpapers-$VERSION"}"
DISTFILE="${2:-$DISTDIR.tar.xz}"

mkdir -p "$DISTDIR"

trap 'rm -rf "$DISTDIR"' 0
trap 'exit 1' HUP INT TERM

cp -R CHANGELOG.md CONTRIBUTING.md README.md \
    src/ VERSION LICENSE \
    Makefile scripts/ "$DISTDIR"

tar -cJf "$DISTFILE" "$DISTDIR/"

rm -rf "$DISTDIR"
