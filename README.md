# git-rhizoid.github.io

The design log and progress record for [Rhizoid](https://github.com/git-rhizoid/rhizoid): fork,
own, and sync git dependencies instead of relying on a package manager. Kept the same way as its
own content, not as prose notes - concepts, decisions, and open items are rows, written as a
Markdown site, published here at the org's own root URL.

- **Read it:** https://git-rhizoid.github.io/
- **The project itself:** [git-rhizoid/rhizoid](https://github.com/git-rhizoid/rhizoid)
- **Working on this repo:** read [`AGENTS.md`](AGENTS.md), run `make setup`, then `make verify`.

## What's here
- [`docs/composed/concepts.md`](docs/composed/concepts.md) - the core ideas (rhizoid-cutting, the additive-file-structure
  guarantee, the tracking/patch branch split, clean patches back upstream).
- [`docs/composed/session-log.md`](docs/composed/session-log.md) - one entry per significant decision: what was done,
  what was considered, what was rejected and why.
- [`docs/composed/next.md`](docs/composed/next.md) - the open work by rank, tracked as data rather than as issues or prose.
- [`docs/composed/sources.md`](docs/composed/sources.md) - what was actually researched before any of this was built.
- [`docs/composed/decisions.md`](docs/composed/decisions.md) - the decisions, the newest first.

## How it works
The data is kept as plain JSON lines in `data/`, its tables declared in `tables.toml`, and checked, kept
canonical by [tad](https://github.com/creation-guidelines/tad-engine), a released Rust tool; the pages in `docs/composed/` are
written by `ikb compose`, one query each (`queries/page-*.sql`).

## Licence

[0BSD](LICENSE).
