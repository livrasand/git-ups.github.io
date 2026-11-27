#!/bin/sh
# Copies the install scripts from the git-ups repo (the single source of truth)
# into this site's static/ folder, then rebuilds the site.
# Assumes the repos are siblings: .../GitHub/git-ups and .../GitHub/git-ups.github.io
set -eu

site_dir="$(cd "$(dirname "$0")/.." && pwd)"
src_dir="$site_dir/../git-ups/scripts"

[ -f "$src_dir/install.sh" ] || { echo "install.sh not found in $src_dir" >&2; exit 1; }
[ -f "$src_dir/install.ps1" ] || { echo "install.ps1 not found in $src_dir" >&2; exit 1; }

cp "$src_dir/install.sh" "$src_dir/install.ps1" "$site_dir/static/"
echo "Synced install scripts from $src_dir"

cd "$site_dir"
hugo
