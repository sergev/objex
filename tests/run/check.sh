#!/bin/sh
# check.sh [-f] EXPECTED COMMAND...: runs the command and compares what it
# prints with the file EXPECTED. Fails on a difference, or on a non-zero
# exit; with -f the command must fail, and the check says so in the output.
fails=0
if [ "$1" = "-f" ]; then
    fails=1
    shift
fi
expected=$1
shift
out=$(mktemp)
trap 'rm -f "$out"' EXIT
"$@" >"$out" 2>&1
status=$?
if [ $fails -eq 1 ]; then
    if [ $status -eq 0 ]; then
        cat "$out"
        echo "check.sh: the program did not fail"
        exit 1
    fi
    echo "check: the program failed, as expected" >>"$out"
elif [ $status -ne 0 ]; then
    cat "$out"
    echo "check.sh: exit status $status"
    exit 1
fi
diff -u "$expected" "$out"
