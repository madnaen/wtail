#!/usr/bin/env sh
set -eu
make -s build
test -x "./wtail"
echo "PASS: wtail builds and is executable"
