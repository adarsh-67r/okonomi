#!/usr/bin/env bash
# Restore into a temporary home: every file lands, a replaced file is backed up, a second run changes nothing.
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
echo old > "$tmp/.bashrc"
HOME=$tmp ./install.sh files >/dev/null
while IFS= read -r -d '' f; do cmp "$f" "$tmp/${f#home/}"; done < <(find home -type f -print0)
[[ $(cat "$tmp"/.local/state/okonomi/backup-*/.bashrc) == old ]]
[[ -z $(HOME=$tmp ./install.sh files) ]]
echo ok
