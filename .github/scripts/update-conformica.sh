#!/usr/bin/env bash
# Point Casks/conformica.rb at the newest published Conformica release,
# pre-releases included. Prints the new version, or nothing if the cask is current.
set -euo pipefail

repo="learnteqs/conformica"
cask="Casks/conformica.rb"

# Newest first. Drafts are not visible to this token, but skip them anyway.
tag="$(gh api "repos/${repo}/releases?per_page=20" \
  --jq '[.[] | select(.draft | not) | select(any(.assets[]; .name | endswith("_universal.dmg")))][0].tag_name // empty')"
if [ -z "$tag" ]; then
  echo "No published release with a universal .dmg was found." >&2
  exit 1
fi
version="${tag#v}"

current="$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")"
if [ "$version" = "$current" ]; then
  exit 0
fi

asset="Conformica_${version}_universal.dmg"
release="$(gh api "repos/${repo}/releases/tags/${tag}")"
asset_id="$(jq -r --arg n "$asset" '.assets[] | select(.name == $n) | .id' <<<"$release")"
if [ -z "$asset_id" ]; then
  echo "Release ${tag} has no ${asset}; the cask's url pattern would not match." >&2
  exit 1
fi
workdir="$(mktemp -d)"
gh api -H "Accept: application/octet-stream" "repos/${repo}/releases/assets/${asset_id}" > "$workdir/$asset"
sha256="$(sha256sum "$workdir/$asset" | cut -d' ' -f1)"

# Cross-check against the checksum GitHub records for the asset, when it has one.
digest="$(jq -r --arg n "$asset" '.assets[] | select(.name == $n) | .digest // empty' <<<"$release")"
if [ -n "$digest" ] && [ "$digest" != "sha256:${sha256}" ]; then
  echo "Checksum mismatch for ${asset}: downloaded ${sha256}, GitHub says ${digest}." >&2
  exit 1
fi

sed -i \
  -e "s/^  version \".*\"$/  version \"${version}\"/" \
  -e "s/^  sha256 \".*\"$/  sha256 \"${sha256}\"/" \
  "$cask"
ruby -c "$cask" >/dev/null
echo "$version"
