# AGENTS.md - how to work in this repository

**Owner**: `git-rhizoid-builder` - the role that keeps git-rhizoid (this design log and the rhizoid tool), whichever session holds it (signing as `git-rhizoid-builder.RUN`); another session sends it the change - a message, or an upstream item naming git-rhizoid - and does not land here itself.

This repo is a small versioned "database" kept as plain files. The data lives as JSON lines, its tables
declared in `tables.toml`; [tad](https://github.com/creation-guidelines/tad-engine), a released Rust tool,
checks it and keeps it canonical, `ikb compose` writes the pages people read, and CI enforces that it stays so. **Work on the content.**

## Setup (once per session)
```
make setup    # installs tad and ikb from their pinned releases (checksums checked)
make verify   # exactly what CI runs
```

## Layout
| Path | What | Who writes it |
|---|---|---|
| `tables.toml` | every table declared as data - fields, types, allowed values, patterns - and the rules across tables | you, by hand (see below) |
| `data/<table>.json` | one JSON object per line (JSONL despite the extension) | `tad` only |
| `docs/composed/*.md` | pages written whole by one query each (`queries/page-*.sql`, listed in `data/composed_pages.json`), published by GitHub Pages with the hand-written `docs/index.md` | `ikb compose` only |

## Rules
1. **Never hand-edit `data/*.json` or `docs/composed/`.** Change a row with `tad set`: it checks the whole repository and keeps nothing that breaks a rule. Then `make compose`.
2. **Always finish with `make verify`**: tad must write the final bytes (`tad canon`), or CI fails on a non-canonical diff.
3. **Integrity lives in `tables.toml`**: ids unique across tables (`unique_ids`), both ends of a relation existing (`references`), everything cited (`appears_in`). `tad check` runs every rule.
4. **Commits follow Conventional Commits** and are linted on the PR; see [`CONTRIBUTING.md`](CONTRIBUTING.md) for the type/scope convention this repo uses and why it matters (it drives the automated release and changelog).
5. **New or changed factual claims need a source**, if your schema has a sources-like table (columns `title`, `url`); `queries/page-sources.sql` writes their page.

## Recipes
Add or change content:
```
tad set concepts --key id --set "name=Name" --set "summary=One-line summary."
tad set concepts --key example-one --set "summary=..."
make compose && make verify
```
A new field: declare it in `tables.toml` (a `[[tables.<table>.fields]]` entry with its `name` and `type`, and `required`, `enum` or `pattern` if it has them), then `make canon`: every line gains the field, empty. A required field is then given a value on every row with `tad set` before `make verify` passes.

Rename a field: `mlr -I --ijsonl --ojsonl rename old,new data/<table>.json`, make the same change in `tables.toml`, then `make canon` (forgetting the declaration is caught by `make check`).

Ask the data anything in SQL - joins, counts, what is missing - and change it the same way; a change through SQL is checked exactly as `tad set` is, and kept only if every rule still holds:
```
tad sql "SELECT status, count(*) FROM backlog GROUP BY status"
tad sql "UPDATE backlog SET status = 'done' WHERE id = 'an-id'"
tad sql --file a-query.sql --format csv
```

## Why it is built this way
- The data is plain text in git: one JSON object per line, so a change to one row is a one-line diff, readable without any tool.
- `tables.toml` declares the tables as data (after Frictionless Data's Table Schema): a person reads it, and [tad](https://github.com/creation-guidelines/tad-engine) checks every row and every rule across tables against it.
- A page is one query (`queries/page-*.sql`): a new table gets a page only when someone records one with `ikb composed-page`.
- tad replaced a vendored Python engine (DuckDB) on 2026-11-11, after giving the same verdicts, the same canonical bytes and the same documents on this repository and three others.
