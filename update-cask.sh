#!/usr/bin/env bash
# Rewrites Casks/suzuri.rb for the newest suzuri-v* release. Needs gh and jq.
set -euo pipefail

cask=Casks/suzuri.rb
release=$(gh api repos/harrywang/suzuri/releases/latest)
tag=$(jq -r .tag_name <<<"${release}")
version=${tag#suzuri-v}
current=$(sed -n 's/^  version "\(.*\)"$/\1/p' "${cask}")

if [ "${version}" = "${current}" ]; then
  echo "Cask already at ${version}."
  exit 0
fi

digest() {
  jq -r --arg name "$1" '.assets[] | select(.name == $name) | .digest // empty' <<<"${release}" | sed 's/^sha256://'
}
arm=$(digest suzuri-aarch64.dmg)
intel=$(digest suzuri-x86_64.dmg)
for sha in "${arm}" "${intel}"; do
  if ! [[ "${sha}" =~ ^[0-9a-f]{64}$ ]]; then
    echo "::error::${tag} is missing a DMG or its sha256 digest; leaving the cask at ${current}."
    exit 1
  fi
done

# Write through a temp file: BSD and GNU sed disagree on `-i`.
sed -e "s/^  version \".*\"/  version \"${version}\"/" \
    -e "s/arm:   \"[0-9a-f]*\"/arm:   \"${arm}\"/" \
    -e "s/intel: \"[0-9a-f]*\"/intel: \"${intel}\"/" \
    "${cask}" > "${cask}.new"
mv "${cask}.new" "${cask}"
echo "Cask ${current} -> ${version}"
