<!-- {% raw %} -->
<!-- Written by `ikb compose` from the rows: change those, not this page. -->

# Decisions

| date | decision | about |
|---|---|---|
| 2026-12-29 | `2026-12-29-tool-bump-takes-out-only-its-own` A tool bump writes Takes-out for a Cargo.lock only when every entry the lock lost is the old pin's or what only it brought along. | tool-bump-takes-out |
| 2026-12-24 | `2026-12-24-a-candidate-hold-is-a-ref-of-the-clone` A tag held back as a candidate is marked by a ref of the clone, refs/rhizoid/hold/TAG, naming the tag object; assemble --push refuses it and status says held, until --release or --drop. |  |
| 2026-12-24 | `2026-12-24-a-tool-edge-moves-its-sha256` A [[tool]] edge names its pinned sums as sha256 = [{key\|line, asset\|path}]; bump moves them with the version, from GitHub's asset digest or the file at the tag, and never writes over a wrong one at the newest version. |  |
| 2026-12-24 | `2026-12-24-rhizoid-is-the-one-follow` rhizoid follow is the one implementation of following an idealkb-style slice; idealkb's bin/follow.sh goes, update-pins.sh calls a pinned rhizoid, and the slice format is specified in rhizoid. |  |
| 2026-12-24 | `log-pages-composed-without-the-slice` The design log's pages are five ikb composed pages; the base takes ikb compose and not idealkb's slice | log-follows-tad-019 |
| 2026-12-23 | `2026-12-23-a-tool-edge-declares-the-other-lines-that-name-its-release` A [[tool]] edge may declare copies = [{ file = GLOB, line = TEMPLATE with {version} }]: the other lines of a follower that name its release, read by status and moved with the pin by bump in one commit. |  |
| 2026-12-13 | `2026-12-13-a-tool-edge-names-the-key-of-the-commit-under-its-tag` A [[tool]] edge may name rev_key beside key: a second key of the pin file holding the commit the newest tag peels to, read by status and bump and moved with the version in one commit. |  |
| 2026-12-08 | `2026-12-08-a-consumer-builds-against-a-worktree-by-a-local-patch` A consumer builds against a cutting's worktree through a Cargo [patch] in its own uncommitted .cargo/config.toml, written by rhizoid use-worktree and taken out by rhizoid use-tag; status says patched-to-worktree and bump moves nothing meanwhile. | cuttings |
| 2026-12-08 | `2026-12-08-a-dated-release-is-its-numbers` A release named by its date (2026-12-07) is read as the numbers 2026, 12, 7: cut tags, status and bump order it with no field on the edge. | cuttings |
| 2026-12-03 | `2026-12-03-ci-pins-idealkb` rhizoid's CI runs the follow conformance test against a pinned idealkb release, moved by rhizoid-bump, not against idealkb main. | follow |
| 2026-12-03 | `2026-12-03-rust-ide-one-in-rhizoid` rhizoid's sessions get the rust-ide-one plugin through rhizoid's own .claude/settings.json: one rust-analyzer bridge per worktree being worked in. | rust-ide-one |
| 2026-11-23 | `2026-11-23-cuttings-live-in-the-graph` A cutting is recorded in the repository graph, as its [[fork]] edge with patches and added; rhizoid.toml, its manifest and init are retired. | rhizcut |
| 2026-11-23 | `2026-11-23-every-pin-one-pushed-mover` Every pin has exactly one mover, named on its edge, and every mover pushes (a timer that lands through the follower's checks); the graph covers a pin table whole; declared own files read as declared. | pins, bump, status |
| 2026-11-23 | `2026-11-23-pins-stay-with-their-readers` Each pin stays in the file its reader reads (idealkb.toml for follow, lab.toml for lpoco-host, Cargo.toml for cargo); rhizoid bump lists them in one place rather than one file holding them all. | slice-consumption, followers-one-pin-bump |
| 2026-11-23 | `2026-11-23-reference-edge` A [[reference]] edge names a source read beside the work: a fixed tag in the work's clone, checked by status, never merged, pushed, bumped or sent back. | graph, status, reference |
| 2026-11-23 | `2026-11-23-rhizoid-carries-the-structure-git-flows` rhizoid carries the git work of linux-phone-oco's structure, generic: assemble, status over kernel edges, send-back, fork to upstream in its graph file. | linux-phone-oco's git flows: kernel topics, integration and sending upstream |
| 2026-11-23 | `2026-11-23-rhizoid-stays-general` rhizoid holds no default path, names, tag pattern or branch scheme of any one project in code: list files and graphs name them; the kernel layout is an example. | rhizoid assemble and rhizoid status |
| 2026-11-23 | `2026-11-23-standard-tools-drive-cut-or-write` git worktree and git rerere: drive the git CLI; b4: drive the git and kernel tools it wraps, not b4 - rhizoid's code is only what no tool has. | rhizoid's kernel flows for linux-phone-oco: assembling test kernels from topic branches, topic and fork status, cutting series versions for upstream |
| 2026-11-23 | `2026-11-23-structure-flows-ranked-first` The backlog order becomes assemble, status over kernel edges, send-back, pins in one place, then follow, slice-consumption, rhizcut, cutting-as-cargo-dependency. | the backlog's rank |
<!-- {% endraw %} -->

