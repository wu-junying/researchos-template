# ResearchOS Template

A WSL-first research knowledge system for GPU optimization, kernel acceleration,
compiler systems, and ML systems research.

## What This Repository Is

This repository is the public template layer of ResearchOS.

It contains:

- docs
- vault templates
- example notes
- helper scripts
- privacy and contribution guidance

It does not contain:

- real paper notes
- real meeting notes
- unpublished ideas
- private PDFs
- Zotero databases
- raw experiment logs

## Core Workflow

```text
Source -> Question -> Experiment -> Project -> Artifact
```

Concept, MOC, Evergreen, Meeting, and Compendium are optional upgrade objects.

## Repository Roles

- `researchos-template/`: public design, templates, scripts, examples
- `my-researchos/`: private instantiated vault with real research content
- `work/`: code repos, raw experiments, executable compendia

## Layout

- `docs/`: setup and design docs
- `vault-template/`: template vault content
- `examples/`: fictional examples
- `scripts/`: setup and import scripts
- `.github/`: issue and PR templates

## Quick Start

1. Create a private vault from `vault-template/`.
2. Keep real notes in a private repository.
3. Keep code and raw outputs in `~/work` or an equivalent workbench.
4. Use `70_Library/papers/` as a Codex-readable paper working set.
5. Run the public safety check before publishing anything derived from private notes.

## Template Update Policy

This repository is not meant to be blindly merged into a private vault.

Only sync:

- `vault-template/`
- reusable scripts
- schema or process docs

Do not treat this repo as a direct upstream for your real note tree.

## Feedback Wanted

- Is the default object model light enough?
- Are the template update rules clear enough?
- Is the paper provenance model useful in practice?
- Are the experiment reproducibility fields sufficient?

