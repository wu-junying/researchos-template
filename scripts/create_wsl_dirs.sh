#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-$HOME}"

mkdir -p "$ROOT/ResearchOS"
mkdir -p "$ROOT/work"/{repos,experiments,compendia,datasets,logs,tmp}

echo "Created WSL ResearchOS root under $ROOT"

