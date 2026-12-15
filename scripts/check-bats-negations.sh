#!/bin/sh
# A leading ! is exempt from set -e. Bats can miss the failed assertion
# when a later command succeeds.
result=0
git --no-pager grep -n -E -e '^[[:blank:]]*!([[:blank:]]|$)' -- '*.bats' || result=$?

case "$result" in
    0)
        echo 'Use run and check the exit status instead of starting a Bats line with !.' >&2
        exit 1
        ;;
    1) exit 0 ;;
    *) exit "$result" ;;
esac
