#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <template_dir> <private_vault_dir>"
  exit 1
fi

TEMPLATE_DIR="$1"
PRIVATE_DIR="$2"

mkdir -p "$PRIVATE_DIR"
cp -a "$TEMPLATE_DIR"/. "$PRIVATE_DIR"/

echo "Created private vault from template:"
echo "  template: $TEMPLATE_DIR"
echo "  private : $PRIVATE_DIR"

