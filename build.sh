#!/bin/sh
# Builds bin/better-gh for this machine. Needs Blood 0.0.26 or later: https://github.com/anomalyco/blood
set -eu
cd "$(dirname "$0")"
command -v blood >/dev/null || PATH="$HOME/.blood/bin:$PATH"
mkdir -p bin
cd src
blood build -o ../bin/better-gh
