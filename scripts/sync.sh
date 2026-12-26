#!/usr/bin/env bash
# Brings Uvea over from Foreplay, the one place where it is edited.
#
#   scripts/sync.sh              fetches Foreplay's master and copies from it
#   scripts/sync.sh ../foreplay  copies from a clone you already have
#
# Everything under crates/ is replaced. Never edit it here: a change belongs in
# https://github.com/xirtus/Foreplay and arrives by itself.
set -euo pipefail
cd "$(dirname "$0")/.."

crates="foreplay-eyes"
from="${1:-}"
if [ -z "$from" ]; then
    from="$(mktemp -d)/foreplay"
    git clone -q --depth 1 --filter=blob:none --sparse https://github.com/xirtus/Foreplay "$from"
    # shellcheck disable=SC2086
    git -C "$from" sparse-checkout set $(printf 'crates/%s ' $crates)
fi

# Only what git knows there, so that nothing unfinished slips in.
rm -rf crates
# shellcheck disable=SC2086
git -C "$from" archive HEAD Cargo.toml $(printf 'crates/%s ' $crates) | tar -x -f - -C . \
    --transform='s|^Cargo.toml$|.foreplay.toml|'

# Links to papers that live only in Foreplay lead there.
find crates -name '*.md' -exec sed -i -E \
    -e 's#\]\((\.\./)+docs/#](https://github.com/xirtus/Foreplay/blob/master/docs/#g' {} +

# The workspace, with the versions Foreplay uses.
{
    echo "# Written by scripts/sync.sh."
    echo "[workspace]"
    echo 'resolver = "3"'
    echo 'members = ["crates/*"]'
    echo
    sed -n '/^\[workspace.package\]/,/^$/p' .foreplay.toml
    echo "[workspace.dependencies]"
    grep -E '^(bevy_math|image) = ' .foreplay.toml
    echo
    sed -n '/^\[workspace.lints.rust\]/,/^$/p;/^\[workspace.lints.clippy\]/,/^$/p' .foreplay.toml
} > Cargo.toml
rm .foreplay.toml
git -C "$from" rev-parse HEAD > .foreplay-commit
cargo update --workspace --quiet
echo "Foreplay $(cut -c1-10 .foreplay-commit)"
