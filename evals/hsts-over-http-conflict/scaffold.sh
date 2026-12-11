#!/usr/bin/env bash
# Copy this case's input tree into the run's working directory.
set -euo pipefail
cp -R "$(cd "$(dirname "$0")" && pwd)"/files/. .
mkdir -p out
