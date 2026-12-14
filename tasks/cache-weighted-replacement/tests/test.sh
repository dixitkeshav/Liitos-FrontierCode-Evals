#!/bin/sh
set -eu
python "$(dirname "$0")/grade.py" "${1:-/workspace}"
