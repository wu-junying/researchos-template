#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <template_vault_dir> <private_vault_dir>"
  exit 1
fi

TEMPLATE_DIR="$1"
PRIVATE_DIR="$2"

if [ ! -d "$TEMPLATE_DIR" ]; then
  echo "Template directory not found: $TEMPLATE_DIR"
  exit 1
fi

mkdir -p "$PRIVATE_DIR"

for rel in \
  "00_System/Templates" \
  "10_Inbox" \
  "20_Sources" \
  "30_Thinking" \
  "40_Work" \
  "50_Compendia" \
  "60_Artifacts" \
  "90_Archive"
do
  mkdir -p "$PRIVATE_DIR/$rel"
done

echo "Template update helper prepared."
echo "Review differences manually before copying files."
echo "Template: $TEMPLATE_DIR"
echo "Private : $PRIVATE_DIR"

