#!/bin/sh
# Checks the package: format, types, tests, examples and memory.
# `LIYANA` names the compiler. Without it, this is `liyana`.
set -eu
cd "$(dirname "$0")"
LIYANA="${LIYANA:-liyana}"

"$LIYANA" fmt . --check
"$LIYANA" check .
"$LIYANA" test .
for example in examples/*.liy; do
    echo "run $example"
    "$LIYANA" run "$example" --check-leaks
done
echo "run tests/programs/files.liy"
folder="$(mktemp -d)"
trap 'rm -rf "$folder"' EXIT
"$LIYANA" run tests/programs/files.liy --check-leaks -- "$folder"
