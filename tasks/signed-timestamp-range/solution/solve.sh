#!/bin/sh
set -eu
patch -p1 < "$(dirname "$0")/reference.patch"
