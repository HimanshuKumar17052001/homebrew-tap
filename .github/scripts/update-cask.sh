#!/usr/bin/env bash
# Points the cask at the app's latest release, if it is newer than the cask and
# verified: its DMG carries a build provenance attestation from the app's Release
# workflow, and matches the release's SHA256SUMS. Prints what it did; changes
# nothing when the cask is current or anything fails to verify.
#
# Needs: gh (authenticated; GH_TOKEN in Actions), perl, shasum.
set -euo pipefail

APP_REPO="${APP_REPO:-HimanshuKumar17052001/localhost-control-center}"
CASK_FILE="${CASK_FILE:-Casks/localhost-control-center.rb}"
WORK="${WORK:-$(mktemp -d)}"

tag="$(gh api "repos/$APP_REPO/releases/latest" --jq .tag_name)"
version="${tag#v}"
if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "::error::The latest release tag $tag is not a plain version."
  exit 1
fi
current="$(perl -ne 'print $1 if /^  version "([^"]+)"$/' "$CASK_FILE")"
newest="$(printf '%s\n%s\n' "$current" "$version" | sort -V | tail -n 1)"
if [[ "$version" == "$current" || "$newest" != "$version" ]]; then
  echo "The cask has $current; the latest release is $version. Nothing to do."
  exit 0
fi
echo "Updating the cask from $current to $version."

dmg="LocalhostControlCenter-$version.dmg"
gh release download "$tag" --repo "$APP_REPO" --pattern "$dmg" --pattern SHA256SUMS --dir "$WORK" --clobber
(cd "$WORK" && grep " $dmg\$" SHA256SUMS | shasum -a 256 -c -)
gh attestation verify "$WORK/$dmg" --repo "$APP_REPO" \
  --signer-workflow "$APP_REPO/.github/workflows/release.yml"
sha="$(shasum -a 256 "$WORK/$dmg" | cut -d' ' -f1)"

V="$version" S="$sha" perl -pi -e 's/^  version "[^"]+"$/  version "$ENV{V}"/; s/^  sha256 "[0-9a-f]{64}"$/  sha256 "$ENV{S}"/' "$CASK_FILE"
grep -q "^  version \"$version\"\$" "$CASK_FILE" && grep -q "^  sha256 \"$sha\"\$" "$CASK_FILE" || {
  echo "::error::The cask was not updated as expected."
  exit 1
}
echo "version=$version" >> "${GITHUB_OUTPUT:-/dev/null}"
echo "Cask now at $version ($sha)."
