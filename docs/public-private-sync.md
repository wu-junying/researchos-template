# Public / Private Sync Policy

## Principle

Do not directly merge the entire public template repo into a private vault with
real content.

## Safe Sync Units

- `vault-template/`
- reusable scripts
- docs that describe process or schema

## Unsafe Sync Units

- entire repository merges into the private root
- public examples mixed into real note folders
- pushing from a private vault to a public remote

## Recommended Practice

- keep the public remote fetch-only
- review template changes explicitly
- copy or patch only the files you want

