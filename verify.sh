#!/bin/sh
# Usage: sh verify.sh FOLDER
# Checks the opened files in FOLDER against MANIFEST.sha256 (kept beside this script).
# Exit status: 0 all files found are unchanged, 1 at least one differs, 2 nothing checked.
[ $# -eq 1 ] && [ -d "$1" ] || { echo "usage: sh verify.sh FOLDER" >&2; exit 2; }
dir=$1
list=$(dirname -- "$0")/MANIFEST.sha256
[ -r "$list" ] || { echo "cannot read $list" >&2; exit 2; }

if command -v sha256sum >/dev/null 2>&1; then
    hash() { sha256sum < "$1"; }
else
    hash() { shasum -a 256 < "$1"; }
fi

good=0 bad=0 absent=0
while read -r want name; do
    case $want in '#'*|'') continue ;; esac    # comment lines
    if [ ! -e "$dir/$name" ]; then
        echo "not there  $name"; absent=$((absent + 1)); continue
    fi
    got=$(hash "$dir/$name") || got=
    if [ "${got%% *}" = "$want" ]; then
        echo "OK         $name"; good=$((good + 1))
    else
        echo "DIFFERENT  $name"; bad=$((bad + 1))
    fi
done < "$list"

echo "$good unchanged, $bad different, $absent not there"
[ "$bad" -eq 0 ] || exit 1
[ "$good" -gt 0 ] || exit 2
