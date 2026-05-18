#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 3 ]; then
  echo "Usage: $0 <pdf_path> <pdf_stem> <note_stem> [vault_root]"
  exit 1
fi

PDF_SRC="$1"
PDF_STEM="$2"
NOTE_STEM="$3"
VAULT_ROOT="${4:-$(pwd)}"

PAPER_DIR="$VAULT_ROOT/70_Library/papers"
NOTE_DIR="$VAULT_ROOT/20_Sources/Papers"

mkdir -p "$PAPER_DIR" "$NOTE_DIR"

PDF_DST="$PAPER_DIR/${PDF_STEM}.pdf"
NOTE_DST="$NOTE_DIR/${NOTE_STEM}.md"

cp "$PDF_SRC" "$PDF_DST"

SHA256=""
if command -v sha256sum >/dev/null 2>&1; then
  SHA256="$(sha256sum "$PDF_DST" | awk '{print $1}')"
fi

if [ -f "$NOTE_DST" ]; then
  NOTE_DST="${NOTE_DIR}/${NOTE_STEM}.draft.md"
fi

cat > "$NOTE_DST" <<EOF
---
type: source
status: unread
year:
authors:
venue:
zotero_key:
zotero_uri:
local_pdf: 70_Library/papers/${PDF_STEM}.pdf
canonical_attachment:
import_source: ${PDF_SRC}
imported_at: $(date +%F)
pdf_sha256: ${SHA256}
areas:
projects:
questions:
tags:
---

# ${NOTE_STEM}

## 一句话总结

## 这篇论文解决什么问题？

## 背景

## 核心想法

## 方法 / 系统设计
- 输入是什么？
- 输出是什么？
- 中间表示是什么？
- 哪些部分是人工设计？
- 哪些部分是自动搜索 / 学习？

## Provenance / 版本信息
- Imported at: $(date +%F)
- From Zotero item:
- Local PDF hash: ${SHA256}
- Note updated at:

## 实验
- Workloads:
- Baselines:
- Metrics:
- Main results:

## 我认为最重要的贡献
1.
2.
3.

## 我不理解的地方
- [[Qxxx_Question_Name]]

## 我觉得可疑或没解决的问题
1.
2.

## 和我研究方向的关系
- Related MOC:
- Related Project:
- Related Question:

## 可能的小实验
- [ ]
EOF

echo "Imported PDF: $PDF_DST"
echo "Created note: $NOTE_DST"

