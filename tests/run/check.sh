#!/bin/sh
# check.sh EXPECTED COMMAND...: runs the command and compares what it
# prints with the file EXPECTED. Fails on a difference or a non-zero exit.
expected=$1
shift
out=$(mktemp)
trap 'rm -f "$out"' EXIT
"$@" >"$out" 2>&1
status=$?
if [ $status -ne 0 ]; then
    cat "$out"
    echo "check.sh: exit status $status"
    exit 1
fi
diff -u "$expected" "$out"
