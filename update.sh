#!/bin/sh
#
# UPDATE A FORMULA
# Made by githugs
#
# Homebrew checks a fingerprint of every download. This gets the new one after you push a tag
#
#   sh update.sh git-hug 1.0.1

set -eu

name=${1:?Which one? Like git-hug}
version=${2:?Which version? Like 1.0.1}

formula=$(dirname "$0")/Formula/$name.rb
url=https://github.com/githugsdev/$name/archive/refs/tags/v$version.tar.gz

if [ ! -f "$formula" ]; then
  echo "There's no formula called $name" >&2
  exit 1
fi

download=$(mktemp)
trap 'rm -f "$download"' EXIT

# Stops here if the tag isn't on GitHub yet
if ! curl -fsSL "$url" -o "$download"; then
  echo "I can't find v$version of $name on GitHub. Push the tag first" >&2
  exit 1
fi

fingerprint=$(shasum -a 256 "$download" | cut -d ' ' -f 1)

# The .bak is there because sed on a Mac wants one
sed -i.bak \
  -e "s|^  url .*|  url \"$url\"|" \
  -e "s|^  sha256 .*|  sha256 \"$fingerprint\"|" \
  "$formula"
rm "$formula.bak"

echo "$name is on $version"
