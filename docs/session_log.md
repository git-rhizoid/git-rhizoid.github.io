<!-- Generated from data/ by tad. Do not edit by hand. -->

# Session Log

<a id="reflect-on-subtree-experience"></a>
### Reflected on the tad/git-subrepo work and proposed a fork-based package manager

Entry date
: 2026-09-22

Done
: After building and battle-testing the tad/git-subrepo system, proposed a different but related system: fork each dependency into an owned repo, add an additive file structure, and automate the fork/sync/patch-back loop. Researched prior art first rather than assuming it was novel.

Considered
: Continuing to extend the tad/subrepo approach itself for third-party dependencies.

Rejected
: tad/subrepo solves "distribute code we originate across our own repos" - a different problem from "own and patch code we do not originate." Kept both rather than merging them.

---


<a id="name-rejected-gita"></a>
### Rejected the name "gita" for a naming collision

Entry date
: 2026-09-22

Done
: Checked before committing to the name and found nosarthur/gita (1,600+ stars, popular, active) already exists as an unrelated multi-repo git CLI tool.

---


<a id="name-chosen-rhizoid"></a>
### Named the project Rhizoid, offshoots rhizoid-cuttings (rhizcut)

Entry date
: 2026-09-22

Done
: "Rhizoid" was picked from the Rhizome ecosystem - the literal botanical term for "resembles a rhizome, simpler," matching the stated framing of this project as a simpler offshoot of Rhizome. Checked for collisions before committing (none found). Individual managed dependencies are "rhizoid-cuttings" (rhizcut), from the horticultural cutting - a piece rooted separately from its parent, independent from then on.

---


<a id="rustnix-first-then-rhizoid"></a>
### Upgraded rustnix into a proper template before generating rhizoid from it

Entry date
: 2026-09-22

Done
: Added CI (fmt/clippy/test/doc/MSRV), release-plz + cliff.toml, PR-title linting, and a tests/ scaffold to grenudi/rustnix, mirroring argenv-opencommons/argenv's proven setup, marked it as a GitHub template, then generated git-rhizoid/rhizoid from it - same sequence as text-as-data-template before software-engineering-canon.

Considered
: Building the CI/release setup directly in the rhizoid repo instead.

Rejected
: Any other future Rust project benefits from the same upgrade to rustnix, not just this one.

---


<a id="mold-linker-bug"></a>
### Found and fixed a real CI-breaking bug: the mold linker requirement

Entry date
: 2026-09-22

Done
: .cargo/config.toml requires the mold linker, present locally only via the Nix devshell. A bare GitHub Actions runner does not have it, so every cargo build/test in CI, and release-plz's own package verification, would have failed. Fixed by installing mold explicitly in both ci.yml and release-plz.yml - found by actually running the CI steps locally with a real toolchain and by watching a real release attempt fail, not by review.

---


<a id="dependabot-msrv-pin-bug"></a>
### Found and fixed Dependabot silently defeating the MSRV job

Entry date
: 2026-09-22

Done
: Dependabot opened a real PR within minutes of rustnix going live, proposing dtolnay/rust-toolchain@1.75.0 -> @1.120.0 in the msrv job - it cannot tell a version pinned as a floor to test against from a version to keep current. Closed the PR without merging and added a Dependabot ignore rule.

---


<a id="publish-false-premature"></a>
### Removed publish = false too early, then restored it

Entry date
: 2026-09-22

Done
: Removed publish = false from rhizoid's Cargo.toml on the assumption a real project should be publishable from the start. A real release attempt then correctly tried to publish an empty v0.1.0 (src/main.rs has no real functionality yet) and failed on a missing CARGO_REGISTRY_TOKEN. Restored publish = false - crates.io has no true delete, only yank, so publishing a placeholder was the wrong call regardless of the token.

Considered
: Adding a CARGO_REGISTRY_TOKEN secret to make the failed publish succeed.

Rejected
: That would have published a genuinely empty crate under the real "rhizoid" name - the missing token was not the actual problem.

---


<a id="adopt-rfc-style"></a>
### Adopted the RFC-like minimal style from text-as-data-template

Entry date
: 2026-09-22

Done
: Pulled the definition-list render.py change via git subrepo pull (clean, no conflicts, this repo uses the stock engine renderer directly) and added the matching _config.yml, _layouts/default.html and assets/css/style.css by hand, since those are not vendored - adapted from text-as-data-template with this repo's own title and description.

Considered
: Waiting for someone to ask for it here specifically, since it was originally scoped to the template repo only.

Rejected
: The whole point of building this system was that engine improvements should be easy to bring in - proving that immediately, on real repos, mattered more than waiting.

---


<a id="research-fork-tooling-patterns"></a>
### Researched prior art before designing the v1 command surface

Entry date
: 2026-09-22

Done
: Looked specifically at how mature tools handle three things this design needed: a destination that varies per managed item rather than being hardcoded (west's manifest: a named remotes list, each project can override which one it uses - see [fork-destination-manifest](concepts.md#fork-destination-manifest)), detecting when reality has drifted from a recorded manifest (Terraform's plan / drift detection: the state file is a record of intent, not a source of truth to trust blindly - see [drift-detection](concepts.md#drift-detection)), and adopting something that already exists instead of always creating new (Terraform's import, kept as a separate command from apply precisely because the two operations have different blast radii - see [adopt-vs-create](concepts.md#adopt-vs-create)). All three map directly onto Rhizoid's stated requirements: per-project fork destination, a CLI that checks real git state rather than only the manifest, and a way to point at an existing satisfactory fork without creating a duplicate.

---


<a id="design-v1-command-surface"></a>
### Settled the v1 command surface and the fork's own metadata file

Entry date
: 2026-09-22

Done
: Seven verbs for v1 (see [rhizoid-command-surface](concepts.md#rhizoid-command-surface)): init, add, import, update, status, refresh, remove. send-upstream (clean patch back to the true upstream) is real and designed but deferred to v0.2, after the core loop is proven on real dependencies. Each managed fork carries its own .rhizoid/module.toml (see [module-metadata-file](concepts.md#module-metadata-file)), mirroring .tad/.gitrepo's pattern already proven in the tad system: a plain, readable file is the source of truth for a module's state, not something buried in commit messages or a separate database.

Considered
: A single add command with a flag choosing create-vs-adopt behavior, and folding status and a Terraform-style separate plan into one command.

Rejected
: A flag with a default is exactly the kind of thing that goes wrong quietly - kept add and import as separate verbs instead, matching Terraform's own precedent (see [adopt-vs-create](concepts.md#adopt-vs-create)). Folding plan into status was kept, though: unlike cloud infrastructure, inspecting local git state and GitHub's API is cheap and side-effect-free, so there is no real cost to always doing it - no need for a separate read-only-vs-mutating split the way Terraform needs one.

---


<a id="defer-consumption-side-again"></a>
### Kept the consumption-side manifest deferred, distinct from this plan

Entry date
: 2026-09-22

Done
: This plan covers the fork-management side only: how Rhizoid forks, tracks, and syncs dependencies into a configured org. How a third repo (something that is not Rhizoid itself) declares "I depend on this org's fork of X at version Y" and pulls it in remains a separate, undesigned problem, kept apart on purpose since the first reflection on this project.

---


<a id="decide-manifest-format-and-auth"></a>
### Decided the manifest format (TOML) and that auth goes through gh for now

Entry date
: 2026-09-22

Done
: Researched the JSON/YAML/TOML tradeoffs specifically for a hand-editable, cross-language project manifest rather than a deeply nested orchestration config (see [manifest-file-format](concepts.md#manifest-file-format)): TOML's comment support and lack of YAML's implicit-typing and indentation footguns fit a manifest people edit by hand, and its array-of-tables syntax matches "a list of modules" directly. Found and weighed the honest counter-case before committing: Cloudflare's Wrangler moved away from TOML-only specifically over its array-of-tables footgun in a heavily hand-edited config - judged as a smaller risk here because the manifest is meant to be edited through add/import/remove rather than freehand, and per-module detail lives in each fork's own .rhizoid/module.toml rather than in one large top-level file (see [distributed-state-no-lockfile](concepts.md#distributed-state-no-lockfile)). Also decided, separately and far more simply: auth goes through an already-authenticated gh for now (see [auth-via-gh](concepts.md#auth-via-gh)), rather than Rhizoid managing its own credentials.

Considered
: JSON/JSONC for the manifest, matching Wrangler's own current recommendation.

Rejected
: JSONC is not a real standard (every parser's comment-stripping behavior differs slightly) and lacks TOML's native date/array-of-tables types; the footgun that pushed Wrangler away from TOML applies less here given how the manifest is actually meant to be edited.

---


<a id="design-boundary-layer"></a>
### Read argenv's real source before designing the boundary layer around it

Entry date
: 2026-09-22

Done
: Fetched argenv's actual API (Input/Arg/Env, the resolve/lint functions) and argenv-cli's own main.rs rather than assuming a clap-like shape from its one-line description. Found it declares flags and environment variables only - no subcommands, no positional arguments (see [argenv-is-flags-and-env-only](concepts.md#argenv-is-flags-and-env-only)). Settled the boundary layer's shape on that basis: a two-crate workspace, rhizoid-core and rhizoid-cli (see [rhizoid-crate-shape](concepts.md#rhizoid-crate-shape)), a hand-written verb dispatcher matching argenv-cli's own reference pattern, argenv Models for each command's named flags (with env fallback, so CI/scripts can drive Rhizoid without touching argv at all), and manifest infrastructure (Manifest/Module types, TOML read/write, a schemars-derived schema, a schema subcommand mirroring argenv-cli's own). The real git/gh operations behind GitPort/GitHubPort are explicitly out of scope for this pass - each command resolves and validates its inputs and loads the manifest, and either does the one thing that needs no GitHub (init) or reports plainly that the rest is not implemented yet.

Considered
: Assuming argenv worked like a typical CLI-parsing crate (subcommands, positional arguments) from its description alone.

Rejected
: Would have produced a design that does not compile against the real crate. Reading the actual source first cost a handful of API calls and avoided building the wrong thing.

---


<a id="implement-boundary-layer"></a>
### Implemented the boundary layer: manifest infra, 7 argenv-typed commands, 39 tests

Entry date
: 2026-09-22

Done
: Two-crate workspace in git-rhizoid/rhizoid (rhizoid-core, rhizoid-cli - see [rhizoid-crate-shape](concepts.md#rhizoid-crate-shape)). init and remove are fully working, needing no GitHub; the other five (add, import, update, status, refresh) resolve and validate their inputs against a real argenv Model, then report plainly that they are not implemented yet rather than pretending to work. Verified locally and on real GitHub Actions, including the MSRV job.

---


<a id="boundary-layer-real-bugs"></a>
### Three real bugs found by building and running this, not by review

Entry date
: 2026-09-22

Done
: Guessed the resolved-invocation type was called Resolved from the README's variable naming; it is actually Resolution. Model::problems() was dead code from the plain binary's perspective even with a passing test calling it, since #[cfg(test)] code is not compiled into that target at all - fixed by having main() call it as a genuine startup self-check on each command's own contract, which is itself consistent with [drift-detection](concepts.md#drift-detection) (verify, do not just trust). A stable-resolved indexmap version needed edition2024, which the declared MSRV (1.75.0) cannot parse; pinned it explicitly and, in fixing this, found Cargo.lock was gitignored (inherited from the rustnix template's generic default) - fixed to be tracked, since a binary crate needs its lockfile committed for an MSRV pin to survive a fresh clone or CI run at all.

---


<a id="joins-the-observatory"></a>
### Rhizoid joins the Open Commons Observatory

Entry date
: 2026-11-10

Done
: Joined with ocoeco init: the mark, the gatherer's caller; the design log's own tables (concepts, backlog, session log) shared as they are, and a path written only from the backlog - the command line, the consumption side, a TUI - whose last stop reads ocoeco's own backlog: ocoeco travelling as a rhizcut.

Considered
: Writing milestones the backlog does not hold.

Rejected
: That: the path says what the project's own records show.

---


<a id="its-idea-for-anyone"></a>
### Its idea, told for anyone

Entry date
: 2026-11-10

Done
: The idea of Rhizoid written as an ordered piece of writing in its own data - borrowed versus owned, a cutting rather than a copy, nothing hidden, what it does not fix, where it stands - for a reader who knows nothing of it.

Considered
: Terse cards of concepts.

Rejected
: Those as the idea: they name the parts for an insider.

---


<a id="its-workings"></a>
### Its workings, told

Entry date
: 2026-11-10

Done
: What delivers and proves the steps reached so far - the design log, the declarations layer and its tests - written under the steps they serve. The TUI and carrying ocoeco are left with nothing under them.

Considered
: Filling every step.

Rejected
: That: a step nothing serves should be seen.

---


<a id="2026-11-11-tad-in-rust"></a>
### tad in Rust replaces the vendored Python engine

Entry date
: 2026-11-11

Done
: This repository moved to tad in Rust: tables.toml is the authority, tad comes from its pinned release, the vendored .tad, schema.sql, load.sql and checks/ are gone, and AGENTS.md got simpler. The open item about dc.py blocking recovery from an empty table closed with it.

---


<a id="2026-11-11-one-word-summary"></a>
### A concept's text is its summary

Entry date
: 2026-11-11

Done
: The concepts table's statement field is now summary, the word the shared language (ocoeco's language.toml) and twenty other projects use; the observatory showed this repository's concepts without their text because of it. Found by checking every project against the shared language.

Considered
: Teaching the shared language a second word for the same thing.

Rejected
: That: one role, one word.

---


<a id="2026-11-18-scope-every-edge"></a>
### Scope from linux-phone-oco's graph research: the follow tool for every edge, status first, by conformance

Entry date
: 2026-11-18

Done
: A research lead of linux-phone-oco measured its repository graph (12 edges, 3 moved by a job, 6 by hand, 5 behind) and the world (no Rust or shell tool carries root-level files down and changes up; only copybara, on a JVM; josh needs a monorepo; subtree/subrepo need a prefix - the tad/subrepo lesson of 2026-09-22 again). It filed status-over-every-edge and follow-by-conformance here and reshaped slice-consumption, followers-one-pin-bump, send-back-writes-the-upstream-item and implement-cli to that order (source linux-phone-oco-base-graph).

Considered
: Porting idealkb's follow.sh into rhizoid now; rhizoid as a template engine; rows as an edge kind.

Rejected
: A port before conformance (the shell works and is tested); a template engine or a merge of data (bases are data); rows (docs' feeds own them).

---


<a id="2026-11-18-unparked-by-the-authors-yes"></a>
### git-rhizoid unparked by the author's yes: the follow tool for every edge, in the research's order

Entry date
: 2026-11-18

Done
: The author's word, verbatim (through the Top Coordinator, 2026-11-18, recorded in linux-phone-oco/docs as session-log 2026-11-18-author-yes-device-layer-and-rhizoid): 'yes, if its the best we came up with, grounded in our extensive research and consideration, which it seems it did, so yes'. It unparks implement-cli with the scope of 2026-11-18-scope-every-edge and its order, now the backlog's rank: 1 status-over-every-edge (passes graph-drift.sh), 2 follow-by-conformance (passes idealkb's bin/test-follow.sh, keeping the pin names its source, one owner per file, the followers-answer gate), 3-4 slice-consumption and followers-one-pin-bump, 5 send-back, 6-7 cuttings (rhizcut, cutting-as-cargo-dependency). Owner: git-rhizoid-builder, who keeps AGENTS.md's Owner line here and in git-rhizoid/rhizoid. Each step replaces shell only once it passes; idealkb's update-pins and follow.sh stay until step 2 passes.

Considered
: Unparking only status and leaving the rest parked; ranking only the first two.

Rejected
: Leaving the order in notes: the rank is a field now, so the next builder reads it rather than infers it.

---


<a id="2026-11-23-decisions-table-standard-tools"></a>
### A decisions table, and its first row: the standard tools - drive, cut, or write

Entry date
: 2026-11-23

Done
: Added a decisions table to tables.toml (shaped like linux-phone-oco/docs' decisions; id in unique_ids) and recorded decision 2026-11-23-standard-tools-drive-cut-or-write on the author's direction of 2026-11-23, weighed by the rhizoid lane coordinator: drive the git CLI for worktree and rerere, drive git and the kernel's own tools rather than b4. Sources gitoxide, git2-rs and git-rerere added.

Considered
: Each tool three ways: drive the CLI, a rhizcut used as a library, our own.

Rejected
: Recording the decision as a session_log row only: a decision with what was rejected is its own table, as in linux-phone-oco/docs.

---


<a id="2026-11-23-structure-flows-on-rhizoid"></a>
### The structure's git flows run on rhizoid: assemble and kernel status ranked first

Entry date
: 2026-11-23

Done
: Landed the needs agreed by the rhizoid lane coordinator with the Steward, after linux-phone-oco/docs decision 2026-11-23-structure-git-flows-run-on-rhizoid: decisions 2026-11-23-rhizoid-carries-the-structure-git-flows and 2026-11-23-structure-flows-ranked-first; new backlog rows assemble-from-list (rank 2), status-over-kernel-edges (rank 3), gix-worktree-add-upstream (unranked); send-back-writes-the-upstream-item (4) and followers-one-pin-bump (5) reshaped, their old text kept; follow-by-conformance, slice-consumption, rhizcut, cutting-as-cargo-dependency re-ranked 6-9. Data only; no code until the coordinator relays that work may resume.

Considered
: The unpark order of 2026-11-18; the merge loop kept in lab-tools.

Rejected
: As in the two decisions' rejected fields.

---


<a id="2026-11-23-rhizoid-assemble-released"></a>
### rhizoid assemble released in v0.1.1

Entry date
: 2026-11-23

Done
: Built backlog assemble-from-list in git-rhizoid/rhizoid (PR #12, released as v0.1.1 by PR #10): rhizoid assemble LIST reads a lab's list file, which rhizoid owns (examples/topics.toml), and merges the list onto its base in a fresh locked worktree under AGENT_WORKTREES/REPO/rhizoid, with git's shared rerere. It stops at a conflict and names the earlier entries that changed the same paths. It tags int/DEVICE/LIST/BASE/N with the recipe; --reproduces compares the trees and --fetch prunes. Git is driven through GitPort (decision 2026-11-23-standard-tools-drive-cut-or-write). A programmer review before landing found seven points; all were fixed before the merge.

Considered
: Persisting rerere.autoUpdate in the clone's config; refusing a local branch behind origin's.

Rejected
: autoUpdate in the clone's config (it would stage rerere's replays in a person's own merges; rhizoid passes it per run); refusing stale local branches (unpushed local work is common on a kernel clone; the recipe names the sha that went in, and the README says so).

---


<a id="2026-11-23-rhizoid-v0-2-0-general-and-integration-status"></a>
### rhizoid v0.2.0: status over integration edges; assemble ends worktrees, reuses unchanged tags, and stays general

Entry date
: 2026-11-23

Done
: Landed git-rhizoid/rhizoid PR #13, released as v0.2.0 (PR #14). Backlog status-over-kernel-edges is done, as general [[integration]] edges. Also in it: the Steward's check of assemble v0.1.1 (--done TAG [--force]; a conflict leaves the worktree unlocked; an unchanged recipe is its tag; tested_commit a commit's sha), the ikb record keys, and decision 2026-11-23-rhizoid-stays-general (--lists required; the list file names its tag template and branch patterns; device is read as name). Three programmer reviews before landing; every point fixed. The send-back row now carries ikb upstream-item's field names.

Considered
: A kernel profile kept as a default; persisting rerere.autoUpdate; refusing every local branch that differs from origin's.

Rejected
: As in decision 2026-11-23-rhizoid-stays-general; flagging stale local branches in status (branch-origin) rather than refusing them in assemble, since unpushed local work is common.

---


<a id="2026-11-23-rhizoid-send-back-released"></a>
### rhizoid send-back released in v0.2.1

Entry date
: 2026-11-23

Done
: Built backlog send-back-writes-the-upstream-item in git-rhizoid/rhizoid (PR #15, released as v0.2.1 by PR #16), general like assemble: send and tag names, checks and recipients are rhizoid's config, the kernel's are an example. A programmer review before landing found seven points, all fixed: a run that cannot finish keeps nothing; no other branch moves; an empty series is refused; dropped commits are counted; a person's format.* config does not reach the series; the recipients command's failure fails the run.

Considered
: Running checks through a shell; leaving a conflicted send worktree for a hand; a built-in list of checkpatch exceptions.

Rejected
: A shell (argv only: a config is not a script); keeping a conflicted send branch (the fix belongs on the topic branch, so nothing is kept); built-in exceptions (they are the check's own arguments, in config).

---


<a id="2026-11-23-rhizoid-v0-2-2-drafts-and-remote-status"></a>
### rhizoid v0.2.2: send-back drafts; status asks origin and the releases source

Entry date
: 2026-11-23

Done
: Landed git-rhizoid/rhizoid PR #17 (status: branch-origin asks origin with ls-remote, so a clone tracking one branch still answers; an integration edge names its releases source and topic-base is not-known-yet without one; remote asks never hang or prompt; a shallow clone's missing release is not-known-yet) and PR #19 (send-back drafts, as the send-back row says), released as v0.2.2 (PR #18). Each was reviewed by the programmer subagent before landing, every point fixed.

Considered
: A --sent SHA flag to mark a version sent now; counting local-only topics as drift.

Rejected
: --sent now (marking a version sent stays the author's one manual step until he wants it); local-only topics as drift (unpushed work is normal; status names them without failing).

---


<a id="2026-11-23-rhizoid-bump-and-release-binary"></a>
### rhizoid v0.2.3: bump keeps every pin in one place; every release carries its binary

Entry date
: 2026-11-23

Done
: Landed git-rhizoid/rhizoid PR #20 (assets.yml: the x86_64 Linux binary and its sha256 attached to every release, as lab-tools does; dispatched for v0.2.2 and checked by download, sha256 -c and a run) and PR #22 (rhizoid bump, backlog followers-one-pin-bump), released as v0.2.3 (PR #21). A programmer review found eight points, all fixed: a pushed branch survives a failed pull request; one pin's error is its row's; the commit is the pin alone; the edit proves nothing else moved; --push and --pr need now.

Considered
: toml_edit for key pins; bumping slices too.

Rejected
: toml_edit (a line edit proven by parsing the whole file against the original with the one key set is enough, with no new dependency); slices (their files are laid by follow, rank 6).

---


<a id="2026-11-23-rhizoid-follow-by-conformance"></a>
### rhizoid v0.2.5: follow lays a slice as idealkb's follow.sh does, byte for byte

Entry date
: 2026-11-23

Done
: Landed git-rhizoid/rhizoid PR #25 (rhizoid follow, backlog follow-by-conformance), released as v0.2.5 (PR #26); and before it PR #23, v0.2.4: a [[tool]] names in also what its gate may change (a Cargo.lock), committed with the pin. Sent orchestration the [[tool]] TOML for the attended pins (surya-lab procedures/steps, google-walleye-lab tools/walleye-tries) with value, gate (cargo check) and also, for docs' graph.

Considered
: Reimplementing diff -u; a regex engine for markers; a shell agreement script.

Rejected
: Reimplementing diff -u (rhizoid drives diff, as it drives git); a regex engine (markers are words; a regex one is refused, on purpose); a shell script (practice 21: the agreement is a Rust test, run in CI).

---


<a id="2026-11-23-slice-consumption-and-rhizcut-design"></a>
### rhizoid v0.2.6: bump moves slice pins through follow; rhizcut designed, waiting for its read

Entry date
: 2026-11-23

Done
: Wrote slice-consumption's remainder against follow and built it: bump now moves a [[slice]] pin through rhizoid follow on a branch, gated (git-rhizoid/rhizoid PR #27, v0.2.6 by PR #28; a programmer review's five points fixed: the commit is what follow laid, nothing outside the follower, owner-repo branch names, the graph's pin proven moved). Recorded decision 2026-11-23-pins-stay-with-their-readers (no follower-wide pin file), split generic-file-back into its own row, and wrote rhizcut's design into its row for the coordinator's read before building.

Considered
: One pin file for every kind; building rhizcut before its design was read.

Rejected
: As the decision says; building first (rhizcut forks on GitHub: outward, the design goes first and the first real fork waits for the author).

---


<a id="2026-11-23-rhizcut-released"></a>
### rhizoid v0.3.0: rhizcut takes and keeps cuttings, recorded in the graph

Entry date
: 2026-11-23

Done
: Built rank 8 (rhizcut) as designed and read by the coordinator: add, import, update, refresh, remove on the graph's [[fork]] edges; GitHub only through GitHubPort's one adapter, gh; every verb a plan, outward steps marked, nothing done without now. Released as v0.3.0 (breaking: init and rhizoid.toml retired). Ran import's dry runs for linux-phone-oco/linux and sxmo-utils against docs' graph, for the author's go through the coordinator.

Considered
: Keeping rhizoid.toml beside the graph; pushing to origin by name.

Rejected
: As the decision says; origin by name (a clone's origin may be the upstream: the fork is found by its URL).

---


<a id="2026-11-23-rhizoid-v0-3-1-and-v0-3-2"></a>
### rhizoid v0.3.1 and v0.3.2: integration cuttings track releases; cut tags for cuttings consumed by Cargo

Entry date
: 2026-11-23

Done
: v0.3.1 (PR #31): an integration cutting records tracks = its integration's releases source, and update pushes nothing for it, reporting status's topic-base. v0.3.2 (PR #33 quoted [patch."URL"] keys, PR #35 cut tags): backlog cutting-as-cargo-dependency done - the last of the ranked backlog.

Considered
: Semver precedence for cut tags; reading the clone's own tags.

Rejected
: Semver (it would sort a cut before its release); the clone's tags (a moved upstream tag would stop every update; rhizoid reads into refs/rhizoid/ instead).

---


<a id="2026-11-23-why-pins-drift-research"></a>
### Research: why the author's pins condition (no drift, no busy work) was not met, and what prevents it by design

Entry date
: 2026-11-23

Done
: Looked at what is (docs' graph and rhizoid v0.3.2 on the lab machine, 2026-11-23): status counted 55 checks, 2 behind, 13 moved by hand. Four pin kinds have four different movers. Three already push by themselves, as user timers on the lab machine that land through land: idealkb-update-pins (hourly) for idealkb.toml slices, tad-update-pins (weekly) for bin/install-tad.sh, and lpoco-host-follow (15 min) for lab.toml tools.lpoco, which installs first and then lands the pin as the record of what runs (docs decision 2026-11-19-host-follows-releases, research host-conveyor). The kinds nothing runs are the [[tool]] Cargo pins (lpoco-attended in surya-lab and google-walleye-lab; walleye's is at 0.41.0 against 0.44.3) and lab.toml tools.rhizoid. Those are moved only when someone runs rhizoid bump. So pin-decision 2026-11-23-pins-stay-with-their-readers' wording, that bump is the only mover, was never true: lpoco has two possible movers (host follow and bump now). Cause 2: tools.rhizoid sat in lab.toml with no edge, and nothing compares a pin file's keys with the graph. Cause 3: status reports a follower's declared own files (idealkb.toml own with [why]) as moved by hand, 13 standing lines, while follow skips them whole (follow.sh lines 38-45 before the marker part at 51). Others: Renovate and Dependabot make behind a passing state by schedule plus automerge once the checks pass. A person sees only the PR whose check failed (Renovate automerge, scheduling; Dependabot schedule.interval). nix flake update runs from a scheduled CI job that opens a PR (update-flake-lock). Renovate finds every dependency by scanning files with managers, so a new dependency is covered without a list (Renovate managers).

Considered
: Make bump the one mover everywhere; a release hook in every source's CI; Renovate itself with regex managers; Dependabot; GitHub auto-merge on bump PRs; generating edges by scanning pin files; a suppress list in rhizoid for declared own files.

Rejected
: See decision 2026-11-23-every-pin-one-pushed-mover.

---


<a id="2026-11-23-rhizoid-v0-3-3"></a>
### rhizoid v0.3.3: a moved tag is a tag-origin finding; status reads own files as declared

Entry date
: 2026-11-23

Done
: v0.3.3 (PR #36, PR #38, release PR #37). Orchestration's bug: bump --fetch stopped with an empty error when git refused to clobber a stale local tag (sxmo-utils-v1.18.1_p20261118 in lab-tools). Tags are now fetched with --porcelain and never forced; each refused tag is moved-by-hand tag-origin (tag, object here, origin's) and the fetch and report go on; every failed git call names the command and git's words (stdout when stderr is empty); --fetch needs git 2.41. Then status-reads-own: a reason in [why] makes a differing own file current; docs' graph went from 13 moved-by-hand own lines to 0. Both reviewed by the programmer subagent; the release asset checked by sha256.

Considered
: For a moved tag: fetch --force (rejected below); skip tags; turn each refused tag into a finding (chosen). For an own tables.toml's part: hide it whenever tables.toml is own; read it as declared only where follow leaves it whole (chosen, status agrees with follow).

Rejected
: fetch --force for tags: local tags are kept on purpose (assembled int/ tags are made locally) and a silent clobber would hide drift. Reading own with own_key in follow: follow is follow.sh's port byte for byte, so status asks how follow reads own instead.

---


<a id="2026-11-23-rhizoid-v0-3-4-to-v0-3-8"></a>
### rhizoid v0.3.4 to v0.3.8: one pushed mover per pin

Entry date
: 2026-11-23

Done
: The ranked backlog under decision 2026-11-23-every-pin-one-pushed-mover, each reviewed by the programmer subagent and released with its asset checked: v0.3.4 moved_by on edges (PR #39); v0.3.5 pin-copies, whole tag names only (PR #41); v0.3.6 bump now --land and the hourly user timer (PR #43); v0.3.7 pin-copies skips rhizoid-records files (PR #45); v0.3.8 [[pins]] table coverage and bump now ending 0 past a standing refusal (PR #47). On docs' graph pin-copies found the real copies (walleye's procedures and CI, surya's procedures/attended-session.rs).

Considered
: For records counted as copies: a skip list in the graph, or in rhizoid; a git attribute declared by the follower (chosen). For the hourly unit's exit: fail on any refusal; pass on a standing one status reports (chosen).

Rejected
: A list of record paths in rhizoid or the graph: it would live away from the files it describes. Failing the unit for a known standing finding: a red unit every hour hides a real failure.

---


<a id="2026-11-23-rhizoid-v0-3-9"></a>
### rhizoid v0.3.9: rhizoid check, a graph never lands ahead of its host

Entry date
: 2026-11-23

Done
: v0.3.9 (PR #49, release PR #50): rhizoid check --graph, a parse-only verb; reviewed by the programmer subagent (every graph-only refusal lives in Graph::parse, so check refuses what status and bump would); the asset checked by sha256, and it reads docs' graph.

Considered
: Ignore unknown fields so an old rhizoid reads a newer graph; refuse them and give CI a way to ask first (chosen).

Rejected
: Ignoring unknown fields: an old rhizoid could move a pin a newer field gives to another mover.

---


<a id="2026-11-23-rhizoid-v0-3-10"></a>
### rhizoid v0.3.10: a failed gate is a draft pull request

Entry date
: 2026-11-23

Done
: v0.3.10 (PR #51, release PR #52), reviewed by the programmer subagent (prefix matching tightened to a release, a failed close ends the run 1, the body capped); the asset checked by sha256.

Considered
: Keep a failed gate as a red unit only; commit it as a draft pull request (chosen).

Rejected
: A red unit only: nobody who owns the follower sees it.

---


<a id="2026-11-23-rhizoid-v0-3-11"></a>
### rhizoid v0.3.11: a failed gate's whole output kept

Entry date
: 2026-11-23

Done
: v0.3.11 (PR #53, release PR #54), reviewed by the programmer subagent (a lone carriage return, a huge line and a small budget kept in bounds, the gate's argv capped); the asset checked by sha256.

---


<a id="2026-11-23-rhizoid-v0-3-12"></a>
### rhizoid v0.3.12: the bump unit's PATH has ~/.cargo/bin

Entry date
: 2026-11-23

Done
: v0.3.12 (PR #55, release PR #56). The coordinator found the 12:04 and 13:00 gate failures: under rhizoid-bump.service lab-tools' attended tests panicked with rust-script NotFound, the unit's PATH having no ~/.cargo/bin (fixed meanwhile in the lab's bump.env). The shipped unit now sets PATH=%h/.cargo/bin:%h/.local/bin:/usr/local/bin:/usr/bin:/bin, and the README says a gate runs with the unit's PATH, not a login shell's. Pages: release asset present on v0.3.12; unit read back from main.

---


<a id="2026-11-23-reference-edge-research"></a>
### Research: where a working system's own source sits beside the work (Android's Pixel 2 kernel beside the port)

Entry date
: 2026-11-23

Done
: Need: agents must read the working system's source before a fix (ideal-agent decision 2026-11-23-a-stop-is-read-before-the-fix); Android's walleye kernel is read a web page at a time, often not at all. What is: the kernel clone linux-phone-oco/linux (grenudi/linux) already holds an informal remote pulpoff (a surya port) and no reference tag. How others do it: porters keep the downstream kernel beside the mainline port and read it while porting (FOSDEM 2022 porting talk; postmarketOS keeps backups of downstream kernels because vendor trees vanish); Android and LineageOS name each repository at a fixed revision in a repo manifest (repo manifest format; a LineageOS local manifest pins android_kernel_google_* by revision). Git's own ways: --reference/alternates borrow objects from another repository but give no named tree and break when that repository is pruned; submodules nest a pinned commit inside the tree, where it gets built and merged. A tag fetched into the same clone gives a fixed, named tree that shares Linux's objects with the port, so git diff, log -S and grep run across both in every worktree.

Considered
: Alternates or clone --reference; a submodule; a separate clone per reference; a repo manifest; a remote-tracking branch; a [[fork]] edge; web pages as today.

Rejected
: See decision 2026-11-23-reference-edge.

---


<a id="2026-11-23-rhizoid-v0-3-13"></a>
### rhizoid v0.3.13: the [[reference]] edge

Entry date
: 2026-11-23

Done
: v0.3.13 (PR #57, release PR #58): [[reference]] in the graph, status's reference check, status --fetch making a missing tag at its commit and never moving one, name-scheme accepting reference tags, assemble refusing them, rhizoid check counting them. The asset checked by sha256; it reads docs' graph (references=0 until walleye's edge lands).

Considered
: Fetch into FETCH_HEAD or into a private ref (chosen); refuse reference tags in assemble only with --graph, or also from rhizoid.graph.toml here (chosen).

Rejected
: FETCH_HEAD: another fetch in the clone may write it between the fetch and the read.

---


<a id="2026-12-03-rhizoid-v0-3-14"></a>
### rhizoid v0.3.14: follow lays a base in a folder; CI pins idealkb v0.32.0

Entry date
: 2026-12-03

Done
: v0.3.14 (PR #61 follow, PR #62 CI pin, release PR #63): rhizoid follow lays a base in the folder its root tad.toml names, its pin at the root, as idealkb's follow.sh does since #121/#123 (v0.32.0); CI's conformance step clones idealkb at v0.32.0. The [[tool]] edge that lets rhizoid-bump move that line was written for docs' rhizoid.graph.toml and checked on a copy (rhizoid check: tools=9; status: current idealkb-follow-conformance 0.32.0); docs' graph is orchestration's, so the edge went to it, not into docs. Then rhizoid PR #60 (rust-ide-one plugin settings) rebased unchanged and landed.

Considered
: Base folder as a path read from text, or as bytes like sed: bytes, so a folder whose name is not UTF-8 is still found (the review's finding).

Rejected
: Landing the CI pin first: its CI would run v0.32.0's test-follow against a follow that did not yet know a base folder.

---


<a id="2026-12-08-lane-resumed-for-two"></a>
### The author resumes rhizoid's lane for two items: cuttings-take-dated-release-tags, then consumer-builds-against-cutting-worktree

Entry date
: 2026-12-08

Done
: The author's words, 2026-12-08, relayed by the Top, answering 'Resume rhizoid's lane for its two missing features?': "Yes, resume it". The lane is resumed for exactly these two, in rank order: cuttings-take-dated-release-tags (13), then consumer-builds-against-cutting-worktree (14). Their first user is grenudi/rust-analyzer, the cutting grenudi/rust-lowering-chains-lensed takes (its item ra-fork-submodule). One builder at medium effort; landed, released, read back; the release's version goes to that lane's owner so its Cargo pin moves onto the cutting through rhizoid. The rest of the lane stays paused.

---


<a id="2026-12-08-dated-release-cut-tags"></a>
### Cuttings take dated release tags: built test first, as decision 2026-12-08-a-dated-release-is-its-numbers

Entry date
: 2026-12-08

Done
: git-rhizoid-builder built backlog row cuttings-take-dated-release-tags in rhizoid: a failing CLI test first (a fixture upstream tagged 2026-11-30, 2026-12-07 and a rolling nightly; import, update now, then status), then one reading of a release's numbers for dots or a date's dashes. update now tags the patch tip 2026-12-07-cut.1 and status reads a follower pinned at it as current.

---


<a id="2026-12-08-consumer-builds-against-worktree"></a>
### A consumer builds against a cutting's worktree: rhizoid use-worktree and use-tag, as decision 2026-12-08-a-consumer-builds-against-a-worktree-by-a-local-patch

Entry date
: 2026-12-08

Done
: git-rhizoid-builder built backlog row consumer-builds-against-cutting-worktree in rhizoid, test first: a fixture cutting (a workspace, crate greet, cut 1.0.0-cut.1) and a consumer pinning it by a Cargo git tag. cargo run says the tag's word; after use-worktree it says the worktree's change, .cargo/ stays out of git, status says patched-to-worktree naming the worktree's folder, and bump now refuses the pin. The change is cut 1.0.0-cut.2; after use-tag the consumer is back on its tag, status says behind, and bump now moves the Cargo tag to 1.0.0-cut.2.

---


<a id="2026-12-08-two-rows-released"></a>
### rhizoid v0.3.16 holds both rows of the resumed lane: dated cut tags (#67) and use-worktree / use-tag (#68)

Entry date
: 2026-12-08

Done
: git-rhizoid-builder landed cuttings-take-dated-release-tags (rhizoid #67, design log #75) and consumer-builds-against-cutting-worktree (rhizoid #68, design log #76), released as rhizoid v0.3.16 (release PR #66), and marked both rows done. Seen while looking: rust-lang/rust-analyzer also tags re-spins as 2026-08-17.1 - a mix of separators, read as no release, so a cut is named after the plain date under it.

---


<a id="2026-12-09-checks-declared-once"></a>
### rhizoid's checks are declared once in make land-check, released as v0.3.17

Entry date
: 2026-12-09

Done
: git-rhizoid-builder landed checks-declared-once (rhizoid #74) by land --route local, Checked-with make land-check on the merged tree; released as v0.3.17 (#71), tag read back at dcfa2f7. land-check runs ci.yml's nine run steps in order; ci.yml is checkout, the toolchain action, the cache and make land-check; pr-title.yml is gone. mold 2.31.0 (shell.nix's version) and Rust 1.75.0 for the MSRV build are fetched sha256-pinned into ~/.cache/rhizoid/tools, laid out beside their folder and moved in whole; the idealkb v0.35.0 clone too. The idealkb pin moved from ci.yml's clone line to the Makefile's IDEALKB_VERSION line; the coordinator had the docs graph's [[tool]] edge changed (docs #1301).

Considered
: Keeping a second CI job on dtolnay/rust-toolchain@1.75.0 for the MSRV build; installing mold with apt as before.

Rejected
: Both: a job of its own is a second list of checks, and land's local route runs on the host with neither rustup nor sudo, so the Makefile fetches both tools itself.

---


<a id="2026-12-09-use-tag-restores-cargo-lock"></a>
### use-tag gives Cargo.lock back, so cargo --locked passes right after it; released as v0.3.18

Entry date
: 2026-12-09

Done
: git-rhizoid-builder landed use-tag-restores-cargo-lock (rhizoid #75, land --route local), released as v0.3.18 (#76), tag read back at 2d51c19. use-worktree keeps the workspace lock it found (cargo locate-project) and the pin manifests' text under the clone's git folder, once the override is written. use-tag gives the lock back whole when no pin moved and the lock changed only in the patched packages; otherwise it takes those packages' folder entries out of the current lock and lets cargo metadata resolve them again from their pins, keeping every other entry. A use-tag that failed at the lock runs again for the lock alone. status names each checkout with no override whose Cargo.lock still takes a Cargo tool pin's packages from a folder (tool-lock, patched-to-worktree). Seven use_worktree tests, the loop ending in cargo run --locked after use-tag.

Considered
: Restoring the kept lock whatever happened in between, and relocking a moved pin with cargo update -p.

Rejected
: The first loses lock changes made under the override (a review found it). cargo update -p cannot name a package whose lock entry is a path once the patch is out (seen in the test), so the folder entries are taken out and cargo resolves only them.

---


<a id="2026-12-09-graph-and-lists-name-their-schema"></a>
### The graph and list files name schemas generated from rhizoid's types; released as v0.3.19

Entry date
: 2026-12-09

Done
: git-rhizoid-builder landed graph-and-lists-name-their-schema (rhizoid #77, land --route local), released as v0.3.19 (#78), tag read back at d818035. schemars moved 0.8 to 1, as grenudi/schema-from-types v0.1.1 expects (tad 0.10.0 and idealkb 0.36.0 take it so). Graph and its edges and the list file's types derive JsonSchema; schema/rhizoid.graph.schema.json and schema/rhizoid.lists.schema.json are committed, held by schema_from_types::hold tests. A [[tool]] takes RawTool's schema with oneOf key/line; the lists schema carries the device alias, deprecated, never with name. A graph rhizoid writes (import, add, remove) names its schema on its first line at its release's tag. Tests: a written graph and every example validated by jsonschema draft-07; refusals agree between the types and the schema. Live: rhizoid v0.3.19 remove wrote a graph whose first line names .../v0.3.19/schema/rhizoid.graph.schema.json (served, same as the tag); ideal-agent schemas --check accepted it against that URL and refused it with an unknown key. rhizoid writes no list file, so only the example names that schema.

Considered
: Writing the line into a list file too; validating only with ideal-agent schemas.

Rejected
: rhizoid writes no list file: each user owns its own. A test in rhizoid with the jsonschema crate (dev-only, Rust 1.85, outside the MSRV build) keeps the proof in the repository.

---


<a id="2026-12-09-changelog-without-a-template"></a>
### release-plz writes rhizoid's changelog in its own form, counted from the last vX.Y.Z tag

Entry date
: 2026-12-09

Done
: git-rhizoid-builder landed changelog-without-a-template (rhizoid #79, land --route local): cliff.toml and changelog_config gone, the User-Facing footer out of CONTRIBUTING.md and AGENTS.md, the root CHANGELOG.md a pointer to crates/rhizoid-cli/CHANGELOG.md. Found and fixed why v0.3.16 to v0.3.19 listed every commit since the first: rhizoid-core had no git_tag_name, so release-plz (git_only) looked for rhizoid-core-vX.Y.Z, found none and took it for an initial release, and changelog_include carried that into rhizoid-cli's. rhizoid-core now reads its last release off v{{ version }} (no tag of its own). Checked with release-plz 0.4.3 update locally, then on the next release PR (#81, v0.3.20): release-plz's own form, compared v0.3.19...v0.3.20, one entry (#80). #79 itself touched no crate, so it brought no release of its own.

Considered
: Keeping cliff.toml with a fixed tag_pattern.

Rejected
: The template was not the cause (its tag_pattern matched v0.3.x); the missing tag name was, and argenv's decision drops the template anyway.

---


<a id="2026-12-09-follow-agrees-with-idealkb-036"></a>
### rhizoid follow agrees with idealkb 0.36's follow.sh; released as v0.3.20

Entry date
: 2026-12-09

Done
: git-rhizoid-builder landed follow-agrees-with-idealkb-036 (rhizoid #80), released as v0.3.20 (#81), tag read back at b7bb1b8. idealkb 0.36 made follow.sh write the pin's first line naming the schema of the release it names (#:schema https://raw.githubusercontent.com/ORIGIN/vVERSION/schema/idealkb.schema.json) when the source has an origin, any other #:schema line taken out; rhizoid follow now does the same, byte for byte. idealkb was not off: its own test-follow.sh asks for it. The Makefile pins IDEALKB_VERSION := 0.36.1, and make land-check passes with it, idealkb's test-follow.sh run with rhizoid standing in.

---


<a id="2026-12-09-follow-agrees-covers-schema-lines"></a>
### rhizoid follow names the schema only in idealkb.toml from a GitHub source, as idealkb 0.36.2; released as v0.3.21

Entry date
: 2026-12-09

Done
: git-rhizoid-builder landed follow-agrees-covers-schema-lines (rhizoid #83, by the local route), released as v0.3.21 (#84), tag read back at 6bd4300 = origin/main. idealkb 0.36.2's follow.sh writes the #:schema line only when the pin file is idealkb.toml and the source's origin URL holds github.com; rhizoid follow now does the same, and name_schema lost its unreachable empty-pin branch. follow_agrees gained ten scenarios compared byte for byte with follow.sh: schema lines first and further down, one already naming the release, a pin without a final newline, first follows from GitHub and from Codeberg, an scp-style GitHub origin, a pin file other than idealkb.toml, an origin on Codeberg, and hosts that only look like github.com (github.example.org, githubXcom). The programmer review found no disagreement; its two test gaps (the scp form not pinned, no near-miss host) were closed before landing. The Makefile pins IDEALKB_VERSION := 0.36.2; rhizoid-bump's #82, failing alone, was closed as superseded.

---


<a id="2026-12-13-bump-moves-schema-lines"></a>
### A device.toml #:schema line needs no new pin kind: a line pin already lists and moves it; proven by a recipe test

Entry date
: 2026-12-13

Done
: git-rhizoid-builder landed bump-moves-schema-lines as a test only (rhizoid #91, local route; no release is due, v0.3.21 stays). A [[tool]] with name lpoco-lab, source lab-tools, tag_prefix lpoco-lab-v, pin device.toml and line = the #:schema URL with {version} in it already lists the pin (kind tool) as behind and moves it on rhizoid/bump/lpoco-lab-VERSION; tried against the real clones with a copy of the docs graph (walleye 0.60.0 -> 0.60.5), and bump.rs now holds a recipe test for walleye shape (line first) and a surya shape. surya-lab has no #:schema line yet. The graph edge is docs' to add.

Considered
: a schema-line pin kind (rejected: the line pin already covers a version mid-line and its read-back refuses a second copy)

Rejected
: new code

---


<a id="2026-12-13-edge-writes-tag-commit"></a>
### A [[tool]] edge's rev_key moves the commit under the tag with the version (rhizoid v0.4.0)

Entry date
: 2026-12-13

Done
: git-rhizoid-builder landed edge-writes-tag-commit: rhizoid #93, released v0.4.0 (release PR #92). rev_key beside key; status and bump read both, bump now moves both in one commit (or the rev alone when only it is behind). Tests: bump.rs (behind listing, version-current rev-behind, one-commit move, rev-only, missing rev refused) and a core status case. Decision 2026-12-13-a-tool-edge-names-the-key-of-the-commit-under-its-tag. The land edge is docs' to add, with land taken out of its unpinned list.

---


<a id="2026-12-23-edge-moves-schema-copies"></a>
### A [[tool]] edge's copies move with its pin (rhizoid v0.5.0)

Entry date
: 2026-12-23

Done
: git-rhizoid-builder landed edge-moves-schema-copies: rhizoid #97 (local route), released v0.5.0 (release PR #98). Tests in bump.rs: behind listing, one-commit move, copies-only branch, stray and second mentions refused, missing line refused, records passed over, with rev_key. A review found two defects before landing (an older copy tag left behind elsewhere; records rewritten), both fixed test first. Tried read-only on surya-lab at osfact 0.57.0: its four parts have no #:schema line now (surya #544), so the edge lists behind until surya restores them. Left: hosts move to v0.5.0, surya restores the lines, docs adds the edge; osfact_sha256 and distribution_sha256 beside the version are not moved by it. Decision 2026-12-23-a-tool-edge-declares-the-other-lines-that-name-its-release.

---


<a id="2026-12-23-follows-idealkb-0451"></a>
### rhizoid follow agrees with idealkb 0.45.1 (rhizoid v0.5.1)

Entry date
: 2026-12-23

Done
: git-rhizoid-builder landed follows-idealkb-0451: rhizoid #101 (local route), released v0.5.1 (release PR #102). The failing test was idealkb's test-follow.sh with rhizoid standing in; idealkb was right: follow did not lay bin/install-ikb.sh and bin/install-tad.sh at the repository root nor delete what a '#! remove = FILE' line names. Both added test first; bump refuses a listed or removed path outside the follower. Left: bump's slice commit writes no Takes-out line as update-pins does, so land may refuse it; send_back.rs tests once collided on a temporary folder in CI (passed on re-run).

---


<a id="2026-12-24-assemble-shares-its-list"></a>
### assemble --push shares a list; status says local-only (rhizoid v0.8.0)

Entry date
: 2026-12-24

Done
: rhizoid #127, released v0.8.0 (#128). Failing tests first on a file:// bare origin, two review rounds. status run read-only on linux-phone-oco's kernel clone found int/surya/proven and int/surya/running fd78d17954a8 tags only in that clone.

Considered
: Push also on an unchanged list whose tag exists (done: the same command shares an earlier tag). status and push compare a tag by its tag object. Left open: a clone reached through a symlink matches no graph edge, so assemble --push takes the release prefix v there; status reports each recipe's newest tag only, not older int/ tags.

Rejected
: Pushing only the refs origin accepts when one is refused (origin could hold a tag without its branches). Moving a ref origin holds behind the clone's (create-only). Pushing or reporting an upstream release tag as base (not the fork's to publish).
