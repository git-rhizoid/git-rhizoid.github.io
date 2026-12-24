<!-- Generated from data/ by tad. Do not edit by hand. -->

# Backlog

<a id="design-consumption-side"></a>
### Design the consumption-side manifest

Status
: open

Note
: How a repo declares "I depend on this org's fork of X at version Y" and pulls it in - deliberately not designed yet, kept separate from the fork-management side.

Opened
: 2026-09-22


<a id="implement-cli"></a>
### Implement the actual rhizoid CLI

Status
: in-progress

Note
: Boundary layer implemented: manifest infra, 7 argenv-typed commands, 39 tests, real CI including MSRV all green (see implement-boundary-layer). init and remove fully work; add/import/update/status/refresh are typed and tested but stubbed, waiting on the GitHubPort adapter. Parked 2026-11-11: tad's duties move into ocoeco; this returns there, or with the first cutting. Reshaped 2026-11-18 (docs research base-graph-measured, base-graph-world; decision 2026-11-18-device-layer-from-docs; upstream item rhizoid-scope-every-edge (linux-phone-oco/docs)): rhizoid's scope is the follow tool for every edge (slice, tool pin, cutting), built in order status-over-every-edge, follow-by-conformance, send-back, cuttings; each replaces shell only once it passes the shell's tests. Unparking implement-cli waits on the author's word. Unparked 2026-11-18, the author said: 'yes, if its the best we came up with, grounded in our extensive research and consideration, which it seems it did, so yes' (through the Top Coordinator, 2026-11-18; docs session-log 2026-11-18-author-yes-device-layer-and-rhizoid): git-rhizoid has the research's scope and order - status-over-every-edge, follow-by-conformance, send-back-writes-the-upstream-item, then cuttings - each replacing shell only once it passes the shell's tests. Owner: git-rhizoid-builder. This item is the umbrella; its first step is status-over-every-edge.

Opened
: 2026-09-22


<a id="verify-pages-root"></a>
### Verify Pages serves at the org root

Status
: done

Note
: git-rhizoid.github.io should serve at https://git-rhizoid.github.io/ once Pages is enabled here, since the repo name matches the org.github.io convention - not yet confirmed live.

Opened
: 2026-09-22


<a id="decide-dot-github-repo"></a>
### Decide whether a separate git-rhizoid/.github repo is worth adding

Status
: open

Note
: For org-wide issue/PR template defaults - a different, smaller thing than this repo, and not yet built.

Opened
: 2026-09-22


<a id="dc-check-blocks-empty-recovery"></a>
### dc.py check() blocks recovering from an all-empty table

Status
: done

Note
: Gone with the switch to tad in Rust (2026-11-11): tad has no rule that every field must appear on some line, so an empty table checks out and canon keeps it - tried on a copy.

Opened
: 2026-09-22


<a id="tui-for-rhizoid"></a>
### Add a TUI for Rhizoid

Status
: open

Note
: Explicitly a later phase, after the CLI (init/add/import/update/status/refresh/remove) is working - not designed at all yet.

Opened
: 2026-09-22


<a id="rhizcut"></a>
### rhizcut: the tool that takes a cutting

Status
: done

Note
: Named by the milestone rhizoid-carries-ocoeco's criteria but never recorded: found 2026-11-12 when ocoeco check followed every link. The milestone is right to depend on it. Design 2026-11-23 (git-rhizoid-builder, for the rhizoid lane coordinator; building waits for its read, the first real fork for the author's go): rhizcut is rhizoid's reserved verbs add, import, update, refresh and remove, built on concepts rhizoid-cutting, tracking-vs-patch-branch, clean-patch-back, fork-destination-manifest, module-metadata-file and auth-via-gh. (1) GitHub only behind GitHubPort (fork, merge_upstream, repo_exists, plus default_branch and open_pr when needed): one adapter, GhCli, drives gh (gh repo fork --org ORG --clone=false; gh api -X POST repos/FORK/merge-upstream -f branch=B; gh repo view --json), never a token of rhizoid's own; the core is tested with a fake port, the CLI with a fake gh on PATH and local bare repositories - no test touches GitHub. (2) A cutting has two branches: tracking (the upstream's branch, named in the manifest, default its default branch) moved only by merge-upstream, fast-forward, never committed to by hand; patch (rhizoid/patch, or the manifest's name) where every change lives, merged from tracking. .rhizoid/module.toml (origin, tracked_ref, last_synced_commit, added_as, attached_on) lives on the patch branch only, so tracking stays fast-forwardable and diff tracking...patch minus .rhizoid/ is the clean patch back. (3) Verbs, each listing what it would do and changing nothing unless given now (practice 8): add SOURCE now forks SOURCE into the org (manifest default or --org), makes the patch branch with module.toml from tracking, pushes it, records [[module]] in rhizoid.toml; import FORK now adopts an existing fork the same way (its upstream read from GitHub's parent); update [MODULE] now runs merge-upstream on tracking, then merges tracking into patch in a fresh worktree (a conflict stops it, names the paths, keeps nothing) and pushes; refresh [MODULE] reads what each fork is and says where the manifest and the forks differ, changing nothing; remove MODULE drops the manifest entry and never deletes a fork (deleting a GitHub repository stays a person's act). (4) Every outward step - a fork created, a branch pushed, merge-upstream - is printed before it is taken and only with now; the first real add waits for the author's go through the coordinator. (5) What follows rhizcut, not in it: status's fork-track already reads tracking against upstream; send-back of the clean patch as an upstream pull request reuses send-back; consuming a cutting as a cargo dependency is cutting-as-cargo-dependency (rank 9), whose pin is a bump [[tool]] key. Rejected: rhizoid's own GitHub token or API client (auth-via-gh: no credentials to keep); module.toml on the tracking branch (merge-upstream could no longer fast-forward); deleting forks in remove (irreversible, outward); a cutting without a patch branch (changes on tracking would conflict with upstream forever). Done 2026-11-23: rhizoid v0.3.0 (git-rhizoid/rhizoid PR #29, release PR #30), with the coordinator's three changes: the graph is the record (decision 2026-11-23-cuttings-live-in-the-graph; rhizoid.toml and init retired); patches = integration for a kernel's topics (no patch branch, nothing pushed); every GitHub-writing verb's first real use per module waits for the author's go through the coordinator. A programmer review's seven points fixed: the fork is the clone's remote by URL (the real sxmo-utils clone's origin is its upstream), merge-upstream checked to be a fast-forward first, add finishes in one run, a failed push's branch adopted, record conflicts block the plan, the graph edit keeps CRLF, quotes and comments. Tests use a fake gh and local bare repositories only.

Opened
: 2026-11-12

Rank
: 8


<a id="slice-consumption"></a>
### Consumption mode for a slice: take a named list of files from a pinned release of a repository into one that has its own files

Status
: done

Note
: Found 2026-11-17 by grenudi/ideal-knowledge-base (research chain-follow-world, decision 2026-11-17-chain-follow-by-slice). Its chain - idealkb to device-template to device bases - lays a slice, not a repository: a source names what it gives (a generic list, files whole or the part between two marker lines), a follower pins a release and names its own files, and the verdict says whether the follower changed a generic file (idealkb's bin/follow.sh ends 3). rhizoid today takes a whole fork (a cutting); this is the consumption side design-consumption-side leaves open. follow.sh and update-pins.sh are the prototype; when rhizoid has it, idealkb can hand its chain over. Also lacking for that chain: the pin read from the follower's own file, a release gate (every follower answers before a release is tagged), and sending a changed generic file back as a patch. Also 2026-11-17: the tools home (linux-phone-oco/lab-tools) has the same slice case for the device-template files that go with a tool - the [boot] manifest skeleton, hook examples, an initramfs skeleton - beside the tool's own version pin (see cutting-as-cargo-dependency, followers-one-pin-bump). Reshaped 2026-11-18 (docs research base-graph-measured, base-graph-world; decision 2026-11-18-device-layer-from-docs; upstream item rhizoid-scope-every-edge (linux-phone-oco/docs)): rhizoid's scope is the follow tool for every edge (slice, tool pin, cutting), built in order status-over-every-edge, follow-by-conformance, send-back, cuttings; each replaces shell only once it passes the shell's tests. Unparking implement-cli waits on the author's word. What is left, written 2026-11-23 against what follow (rank 6) does: laying a slice and reading the pin from the follower's own file are done by rhizoid follow; (a) a slice pin moved on a branch, gated like a tool, is bump now (built here); (b) one pin file the follower owns for every kind is not built - decision 2026-11-23-pins-stay-with-their-readers; the release gate stays idealkb's followers-answer.sh (it asks idealkb's queries); sending a changed generic file back as a patch is its own row, generic-file-back.

Opened
: 2026-11-17

Rank
: 7


<a id="cutting-as-cargo-dependency"></a>
### A cutting consumed by a language manager: the patched fork of a Rust tool as a cargo git dependency at a pinned tag, written and bumped by rhizoid

Status
: done

Note
: Found 2026-11-17 by linux-phone-oco/docs (research bringup-home-follow-and-rhizoid, decision 2026-11-17-bringup-in-lab-tools). A device repository uses lab-tools' bringup as a pinned binary or cargo git dependency; when it must patch the tool itself before upstream takes the change, the true case is a cutting of lab-tools (tracking branch pristine, patch branch merged from it, clean patch back). What rhizoid lacks is the consumption side for it: the follower declares this tool, this cutting, this tag, and rhizoid writes the pin where the language manager reads it (Cargo.toml git tag or [patch] entry; a rust-script file's cargo header; a version line in a manifest) and bumps it when the tracking branch has a new release - the open item design-consumption-side, for a case that now has a user. Until then: a plain fork and a [patch] line by hand, recorded as a problem. What is left, written 2026-11-23 (git-rhizoid-builder) against v0.3.1: the pin itself is a bump [[tool]] key - the Cargo git tag (value = "PREFIX{version}SUFFIX"), or the tag in a [patch."https://github.com/OWNER/REPO"] entry (quoted key parts, built in PR #33); the gate is cargo check and also = [Cargo.lock] (v0.2.4); a rust-script header or a manifest version line is a [[tool]] line. Left to decide: where a cutting's own releases come from, the tags bump moves a pin to. Proposed: (1) rhizoid update ... now, for a one-branch cutting whose tracking moved to a new upstream release, merges it into the patch branch (as now) and then tags the patch tip RELEASE-cut.N (lpoco-v0.43.0-cut.1; N counts this cutting's tags on that release) and pushes the tag - outward, behind now, first use behind the author's go; (2) a [[tool]] may say tag_suffix = "-cut.N", so bump reads the newest of those tags (release first, then N) as the release to pin. Rejected so far: tags made by hand (every bump would wait on a person tagging the fork); the upstream's own tag names on the fork (they would collide with the upstream's tags the fork carries); a branch pin in Cargo (cargo git branch pins move under the follower without a bump and cannot be reproduced). Done 2026-11-23: rhizoid v0.3.2 (git-rhizoid/rhizoid PR #35 with PR #33, release PR #34), as the coordinator agreed: a one-branch cutting may say cut_tags = "PREFIX"; update ... now tags the patch tip RELEASE-cut.N and pushes the tag (outward, behind now, first use per module behind the author's go), only when the patch tip differs from the newest cut tag's commit; a [[tool]] says tag_suffix = "-cut.N" and bump pins the newest cut, never a plain upstream tag the fork carries; cuts ordered by release then N, never semver (said in the README); the upstream's releases and the fork's cuts are read in rhizoid's own refs (refs/rhizoid/...), so the clone's tags are never written. A programmer review's five points fixed.

Opened
: 2026-11-17

Rank
: 9


<a id="followers-one-pin-bump"></a>
### Many followers, one pin and one verdict: a slice, a cutting and a tool version bumped by the same weekly job

Status
: done

Note
: Found 2026-11-17 by linux-phone-oco/docs (same research). A device repository follows three sources - idealkb (a slice), device-template (a slice) and lab-tools (a tool version, maybe a cutting) - each with its own pin line, and today an updater (idealkb's update-pins.sh) only for the slices. Lacking: one pin file the follower owns (source, kind slice|cutting|tool, release), one command that bumps every pin to the newest release and opens a pull request per source, and one verdict (up to date, behind, own change to a generic file) that CI can gate on. update-pins.sh and follow.sh's exit 3 are the prototype; slice-consumption is the first kind. Reshaped 2026-11-18 (docs research base-graph-measured, base-graph-world; decision 2026-11-18-device-layer-from-docs; upstream item rhizoid-scope-every-edge (linux-phone-oco/docs)): rhizoid's scope is the follow tool for every edge (slice, tool pin, cutting), built in order status-over-every-edge, follow-by-conformance, send-back, cuttings; each replaces shell only once it passes the shell's tests. Unparking implement-cli waits on the author's word. Reshaped 2026-11-23 (decisions 2026-11-23-rhizoid-carries-the-structure-git-flows, 2026-11-23-structure-flows-ranked-first; linux-phone-oco/docs decision 2026-11-23-structure-git-flows-run-on-rhizoid): every pin's status in one place (lab.toml lpoco, idealkb.toml, device-template slices, procedures' lpoco-attended pins); repo-only bumps as pull requests; a gated bump (--gate CMD, e.g. lpoco-attended check) for attended pins; lab.toml lpoco: rhizoid bumps the pin, lpoco-host follow installs. Not Renovate. Done 2026-11-23: rhizoid v0.2.3 (git-rhizoid/rhizoid PR #22, release PR #21). rhizoid bump lists every tool and slice pin of a graph in one place with its newest release (changing nothing); rhizoid bump now bumps each tool pin behind on a branch rhizoid/bump/TOOL-VERSION of the follower's clone from the graph's revision, in a fresh worktree, the pin alone edited and proven (the file parses as the original with that one key set), a tool's gate (an attended pin's check, e.g. lpoco-attended check) passed before the commit; --push pushes, --pr opens the pull request with gh; --fetch first. A [[tool]] key may carry more than the version (value = "lpoco-attended-v{version}", a Cargo git tag). Slices stay follow's (rank 6). lpoco-host follow installs what lab.toml pins. Not Renovate. Since PR #20 every release carries the x86_64 Linux binary and its sha256 (assets.yml), which lab-tools' kernel assemble installs.

Opened
: 2026-11-17

Rank
: 5


<a id="send-back-writes-the-upstream-item"></a>
### Sending a change back: a patch to the source as a pull request, and the follower's own record of it

Status
: done

Note
: Found 2026-11-17 by linux-phone-oco/docs (same research). clean-patch-back says a diff of the patch branch against the pristine tracking branch is a clean patch; the CLI that makes it and opens the pull request is stubbed. The follower's bases keep an upstream item per change (idealkb: ikb upstream-item, form patch, draft, ready on the person's word, sent with the PR address, landed when released). Lacking: a rhizoid verb that, for a changed generic file or a patch branch, writes the patch, opens the pull request only after the person says ready, and returns the PR address and later the release that carried it, in a form the follower's record command takes - without rhizoid knowing that base's tables. It never sends in the person's name by itself. Reshaped 2026-11-18 (docs research base-graph-measured, base-graph-world; decision 2026-11-18-device-layer-from-docs; upstream item rhizoid-scope-every-edge (linux-phone-oco/docs)): rhizoid's scope is the follow tool for every edge (slice, tool pin, cutting), built in order status-over-every-edge, follow-by-conformance, send-back, cuttings; each replaces shell only once it passes the shell's tests. Unparking implement-cli waits on the author's word. Reshaped 2026-11-23 (decisions 2026-11-23-rhizoid-carries-the-structure-git-flows, 2026-11-23-structure-flows-ranked-first; linux-phone-oco/docs decision 2026-11-23-structure-git-flows-run-on-rhizoid): rebase topic/ITEM onto the target tree onto send/ITEM/vN (stop naming the commit at a conflict); format-patch --cover-letter -vN --base into the folder given (upstream/LIST/ITEM/vN-draft/); range-diff vs topic/ITEM/vN-1; a changelog skeleton from it; --base and the tested commit (passed in, never guessed) for SEND-NOTES; get_maintainer.pl recipients; checkpatch --strict stops it (a missing SoB and an unresolvable Fixes listed, not hidden); W=1 / dt-check as a check command by exit code. Out: signing, re-authoring, send-email, pushing, lore, b4, claims in the cover letter. Record fields, settled by ikb 2026-11-23 (relayed by the Top Coordinator): send-back prints exactly ikb upstream-item's option names as key=value - version=vN, carried-in=FORK/topic/ITEM (FORK the fork's upstreams id, from the graph), local-ref=topic/ITEM/vN, file=upstream/DEST/ITEM/ (it must start with upstream/); never sent-on or forwarded. Base, base_sha and the tested commit are printed as they are; the caller puts them in the item's note. Done 2026-11-23: rhizoid v0.2.1 (git-rhizoid/rhizoid PR #15, release PR #16), general under decision 2026-11-23-rhizoid-stays-general. rhizoid send-back BRANCH --onto REF --out DIR [--config FILE] [--tested SHA] [--fork ID]: rebase onto the target in a fresh worktree (authorship kept, nothing signed, no other branch moved; a conflict names the commit and keeps nothing); format-patch --cover-letter -vN --base into --out with --range-diff against the previous version's tag and a changelog skeleton; the checks and the recipients command are argv in rhizoid's config [send] (the Linux kernel's checkpatch --strict, W=1, dt_binding_check and get_maintainer.pl are examples/kernel-send.toml; exceptions are the check's own arguments); SEND-NOTES with the base, the tested commit and every check's output; the version tag and send branch made only when every check passes. Prints ikb's keys version, carried-in, local-ref, file. Out: signing, re-authoring, send-email, pushing, lore, b4, claims in the cover letter. Reshaped in v0.2.2 (2026-11-23, PR #19), after the recorded flow (docs decision 2026-11-23-structure-kernel-topics-and-integration: topic/ITEM/vN is the author's signed, sent tip) and the upstreams lane: send-back makes drafts - numbered one past the versions sent ({branch}/v{n}, tagged by the author: the one manual step, git tag topic/ITEM/vN <signed tip>), tagged {branch}/v{n}-draft; a re-run for the same N is cut beside the earlier draft and replaces it only when ready (replaced=yes), never a branch, tag or folder that is not this draft's; range-diff against the version last sent; a shallow history that cannot hold the base or the version last sent is refused before writing; local-ref is the branch, draft=vN and draft_tag replace version=; a step with fails = false is reported only (the draft's expected checkpatch findings, as data in examples/kernel-send.toml); the cover letter's testing line is a marked blank.

Opened
: 2026-11-17

Rank
: 4


<a id="status-over-every-edge"></a>
### rhizoid status: one read-only report over every edge a repository has - a slice (pin vs source release, followed files equal, own files on their way up), a tool pin (vs latest tag), a cutting (tracking vs upstream head) - exit 1 on drift

Status
: done

Note
: Found 2026-11-18 by linux-phone-oco (docs research base-graph-measured, base-graph-world; decision 2026-11-18-device-layer-from-docs; upstream item rhizoid-scope-every-edge (linux-phone-oco/docs)). The first command to build: no risk, it replaces docs' graph-drift.sh (36 FAIL today) and passes it line for line. Edges are read from the pin files followers already own (idealkb.toml, devicebase.toml, lab.toml [tools], a fork's .rhizoid/module.toml), so the follower lists derive from the pins. Rust with argenv, the CLI's status command. Unparked 2026-11-18 (see implement-cli): first in the author's order. Built in rhizoid-cli: status reads a graph file of the edges and each follower's own pin files at origin/main, reports every edge current, behind or moved by hand, exits 1 on drift, and is proven by graph-drift.sh's cases as fixtures and by agreeing with graph-drift.sh run on the real graph. Released 2026-11-18 as git-rhizoid/rhizoid v0.1.0 (PRs 7, 8, 9): rhizoid status over a graph file (examples/linux-phone-oco.graph.toml: slice, device layer, tool pin, fork), agreeing with graph-drift.sh edge by edge on the real graph (tests/agree-with-graph-drift.sh). The graph file exists because idealkb.toml names no source: when pins name theirs (follow-by-conformance, rule one), the follower lists derive from the pins and the file shrinks to what pins cannot say. The graph file for the real graph belongs in linux-phone-oco/docs, whose owner keeps graph-drift.sh. Next: follow-by-conformance.

Opened
: 2026-11-18

Rank
: 1


<a id="follow-by-conformance"></a>
### rhizoid follow lays a slice exactly as idealkb's bin/follow.sh does, proven by its fixtures, before update-pins calls it

Status
: done

Note
: Found 2026-11-18 by linux-phone-oco (docs research base-graph-measured, base-graph-world; decision 2026-11-18-device-layer-from-docs; upstream item rhizoid-scope-every-edge (linux-phone-oco/docs)). Passes grenudi/ideal-knowledge-base bin/test-follow.sh byte for byte and keeps three things its owner names: the pin names its source, one owner per file (check-one-owner), the followers' gate before a release (followers-answer.sh). Adds #! from = DIR/ and own needing an upstream item (idealkb items idealkb-slice-from-prefix, idealkb-own-needs-item) only after idealkb has them. Until it passes, the shell is the tool. Blocked by status-over-every-edge. Done 2026-11-23: rhizoid v0.2.5 (git-rhizoid/rhizoid PR #25, release PR #26). rhizoid follow --source DIR BASE VERSION prints, writes and ends as idealkb's bin/follow.sh does: tests/follow_agrees.rs lays 13 scenarios with both and compares stdout, stderr, exit and tree byte for byte, and runs idealkb's own bin/test-follow.sh with its follow.sh handing over to rhizoid - all pass, in CI on every change against idealkb's main. A programmer review probed eleven more inputs where they differed (CRLF, own lists, a pin that is a generic file, deleted own files, remote URL forms, NULs, links); all are matched now. Parts on purpose, in rhizoid's README: a regex marker is refused, a failed write says rhizoid's words, bash's NUL warning is not printed. check-one-owner, slice-changed and followers-answer stay idealkb's (followers-answer calls follow.sh, so it keeps working whichever lays the files). Handing over - follow.sh exec-ing rhizoid, update-pins calling it - is idealkb's change, for its owner.

Opened
: 2026-11-18

Rank
: 6


<a id="assemble-from-list"></a>
### rhizoid assemble: a named list of branches merged onto a fresh base in a worktree, rerere shared, stopped at a conflict naming both, tagged int/DEVICE/LIST/BASE/N

Status
: done

Note
: List format owned by rhizoid (TOML; named lists [lists.NAME]; base a tag or a fork commit; entries in order, each a topic/ITEM or backport/ITEM/BASE branch with for and state = known-good (test_run, tested_commit) or trying); a fresh worktree each time in the home, git merge with rerere.enabled + autoUpdate; at a conflict it stops and names the entry and the earlier entry that touched the same paths; an annotated tag with the base and every sha; --reproduces COMMIT compares TAG^{tree} with the commit's tree (surya: 29d92793b); several assembled worktrees alive at once, locked while wanted (walleye); output key=value and --json for the caller's record command (fields: ikb's answer pending). Proof: a fixture repository - two topics assemble to a tag holding both; a conflict stops naming both; reproduces says equal and says which paths differ; a worktree outside the home is refused. Decisions 2026-11-23-rhizoid-carries-the-structure-git-flows, 2026-11-23-standard-tools-drive-cut-or-write; linux-phone-oco/docs decision 2026-11-23-structure-git-flows-run-on-rhizoid. Done 2026-11-23: rhizoid v0.1.1 (git-rhizoid/rhizoid PR #12, release PR #10), proven by crates/rhizoid-cli/tests/assemble.rs on a fixture repository - both topics in the tag, a conflict naming both, reproduces equal and the differing paths, a worktree outside the home refused, N+1 on a second run, rerere replaying a resolution made by hand. Each entry's report says merged, rerere-resolved or already-in. The clone's config gains rerere.enabled only. A local branch wins over origin's. The ikb fields are still open; the report is key=value or --json and can be extended.

Opened
: 2026-11-23

Rank
: 2


<a id="status-over-kernel-edges"></a>
### rhizoid status over topic, backport, int and fork edges

Status
: done

Note
: A topic's base vs the newest upstream tag; an int tag's recipe read back from its message; commits on int/ not made by assemble; a branch outside the scheme (the scheme as data in the graph file: topic/ITEM, backport/ITEM/BASE, wip/LANE/WHAT, int/DEVICE/LIST; tags topic/ITEM/vN, int/DEVICE/LIST/BASE/N, archive/NAME); an assembled worktree whose tree differs from its tag; fork -> upstream from the graph (linux, sxmo-utils); --fetch fetches with --prune. Unknowns shown as not known yet. From the Steward's point 4 and walleye. Decision 2026-11-23-rhizoid-carries-the-structure-git-flows; linux-phone-oco/docs decision 2026-11-23-structure-git-flows-run-on-rhizoid. Done 2026-11-23: rhizoid v0.2.0 (git-rhizoid/rhizoid PR #13, release PR #14). It is general under decision 2026-11-23-rhizoid-stays-general: a graph's [[integration]] edge (repo, release_prefix, scheme, topics, assembled) and not a kernel edge, and the kernel layout is examples/kernel.graph.toml. Checks: name-scheme (an int/ branch is outside the kernel example's scheme: test kernels are tags only), topic-base, branch-origin (a local topic that differs from origin's), recipe (each assembled list's newest tag read back; a tag of the assembled shape without a recipe), worktree-tag (rhizoid's worktrees, locked or left unlocked at a conflict). not-known-yet is never drift. --fetch prunes branches, never tags. Fork -> upstream stays a [[fork]] edge. The same release carries the Steward's three assemble refinements (--done TAG, an unchanged list makes no tag, tested_commit a full sha) and the ikb keys (entry.N.source, one BRANCH.WITH.DOTS=sha line per entry, tested=).

Opened
: 2026-11-23

Rank
: 3


<a id="gix-worktree-add-upstream"></a>
### Offer gitoxide worktree add/lock as an upstream pull request

Status
: open

Note
: Only with the author's go (decision 2026-11-23-standard-tools-drive-cut-or-write): the first candidate for a cutting with wrapping code; until then rhizoid drives git worktree.

Opened
: 2026-11-23


<a id="generic-file-back"></a>
### Send a follower's changed generic file back to its source as a patch

Status
: open

Note
: Split from slice-consumption (2026-11-23): when follow ends 3, the follower changed a file its source gives; the change belongs upstream. Lacking: a verb that makes the follower's version of that file a branch of the source's clone (the release the follower pins as its base) and a pull request, never in the person's name by itself - the slice case of send-back, for single files and marked parts.

Opened
: 2026-11-23


<a id="status-names-git-errors"></a>
### A failed git call names git's error; a local tag that differs from origin's is a finding, not a stop

Status
: done

Note
: Orchestration, 2026-11-23: bump --fetch on lab-tools' clone stopped with an empty error; git had refused the stale local tag sxmo-utils-v1.18.1_p20261118 (would clobber existing tag). Every git failure prints its command and stderr (status, assemble, bump). A tag the clone holds differently from origin is moved-by-hand naming both shas, and the run goes on. No fetch --force: local tags (assembled int/ tags) stay. Proof: a fixture clone with a local tag differing from origin's. Done in rhizoid v0.3.3 (PR #36): every failed git call names its command and git's words (stdout when stderr is empty); a refused tag is moved-by-hand tag-origin; --fetch needs git 2.41.

Opened
: 2026-11-23

Rank
: 1


<a id="status-reads-own"></a>
### status reads a slice follower's own and [why] as declared

Status
: done

Note
: Decision 2026-11-23-every-pin-one-pushed-mover (4); idealkb decision 2026-11-23-own-files-read-as-declared, its item rhizoid-status-reads-own. Done in rhizoid v0.3.3 (PR #38): an own file differing from the source's at the pin is current when the pin file's [why] gives a reason (printed, with a note when a release since the pin changed it); upstream:ITEM stays a candidate; no reason stays moved-by-hand and says so. An own tables.toml reads the same where follow reads it as own (follow leaves an own file whole, marked part included); a part file follow would not read as own (follow reads a one-line own = [...], as follow.sh) is behind. The names come through the [[slice]] edge (own_key, why_key; defaults own and why). Proof: status on docs' graph at origin/main went from 13 moved-by-hand own lines (v0.3.2) to 0 (v0.3.3, all 13 current, declared).

Opened
: 2026-11-23

Rank
: 1


<a id="pin-mover-on-edge"></a>
### Each pin's one mover is named on its edge (moved_by); bump now moves only rhizoid-bump's

Status
: done

Note
: Decision 2026-11-23-every-pin-one-pushed-mover (1). moved_by on [[tool]] and [[slice]], default rhizoid-bump; bump lists every pin with pin.N.moved_by and skips the others under now. docs' graph then names idealkb-update-pins, tad-update-pins and lpoco-host-follow (orchestration's edit). Proof: bump now on a fixture with a pin moved by another job leaves it, and lists it. Done in rhizoid v0.3.4 (PR #39): moved_by on [[tool]] and [[slice]], never empty; bump lists pin.N.moved_by and under now moves only rhizoid-bump's pins, its exit counting only those.

Opened
: 2026-11-23

Rank
: 2


<a id="bump-lands-on-a-timer"></a>
### bump now --land lands each bump through the follower's checks; a shipped user timer runs it hourly

Status
: done

Note
: Decision 2026-11-23-every-pin-one-pushed-mover (2). The graph's [bump] land argv (e.g. ["land"]) runs on each pushed bump branch; a failing gate or check leaves the PR and says why. packaging/systemd/rhizoid-bump.{service,timer} on idealkb-update-pins' pattern (token from the lab's private file). Orchestration enables it on the lab host. Proof: a fixture follower whose land stand-in passes gets the pin on main; one that fails keeps the branch and the PR, and the run names it. Done in rhizoid v0.3.6 (PR #43): --land runs [bump] land in the bump's worktree on its branch; a refused land keeps the PR (pin.N.land_error), and a later run says branch-exists - it waits for a hand. packaging/systemd/rhizoid-bump.{service,timer}: graph from origin/main of RHIZOID_GRAPH_CLONE (~/.config/rhizoid/bump.env). Enabling it on the lab host is orchestration's.

Opened
: 2026-11-23

Rank
: 4


<a id="pin-table-coverage"></a>
### The graph covers a pin table whole: a pinned key no edge covers is a finding

Status
: done

Note
: Decision 2026-11-23-every-pin-one-pushed-mover (3). [[pins]] names a follower's file and table (lab.toml [tools]; a Cargo.toml's git dependencies) and unpinned keys each with a why (tools.land and agent-env pin git revs; oco-work unknown). status pin-coverage: a key neither an edge nor unpinned is moved-by-hand, naming it. Proof: adding a key to a fixture's [tools] with no edge makes the finding; listing it unpinned with a why clears it. Done in rhizoid v0.3.8 (PR #47): [[pins]] follower, file, table, git_only, unpinned; pin-coverage names every problem in one line (uncovered keys, unpinned names the table lacks or an edge covers); an empty why is refused at parse. On docs' graph with a [[pins]] for lab.toml [tools], unpinning land, agent-env and oco-work makes it current (lpoco and rhizoid by their edges). The same release makes bump now end 0 past a refusal for copies (decision 2026-11-23-every-pin-one-pushed-mover (7)).

Opened
: 2026-11-23

Rank
: 5


<a id="pin-one-copy"></a>
### One pin, one place: status finds a second copy of a pin's tag name; bump refuses to move one copy of several

Status
: done

Note
: Decision 2026-11-23-every-pin-one-pushed-mover (5). google-walleye-lab #790: the attended pin was also in the procedures' headers and CI, so bump moved one of three. pin-copies: git grep of the follower's tracked files at origin/main for the tag name bump writes (tag_prefix + version + tag_suffix) outside the pin file and its also files; each hit is moved-by-hand with file:line. bump now refuses such a pin (pin.N.state=refused, copies named). Ranked before the timer, so a timer never lands a half-moved pin. Proof: a fixture follower with the tag in a second file - status names it and bump refuses; without it, bump moves the pin. Done in rhizoid v0.3.5 (PR #41): whole tag names only (v0.17.10 or v0.17.1-cut.2 is no copy); a tool with no tag prefix is not searched. On docs' graph it found the real copies (walleye's procedures and CI, surya's procedures/attended-session.rs) and records too - split off as pin-copies-skip-records.

Opened
: 2026-11-23

Rank
: 3


<a id="pin-copies-skip-records"></a>
### pin-copies skips the files a follower marks as records with a git attribute

Status
: done

Note
: The rhizoid lane coordinator, 2026-11-23, checking v0.3.5 on docs' graph: pin-copies counted history that names a version as copies (docs' research/base-graph/2026-11-18/measured.md for tad-v0.7.1; walleye's data/backlog.json and its rendered docs/backlog.md) - not a second pin, and back after every bump, the busy work the condition rules out. A follower marks its record paths in its own .gitattributes (data/** rhizoid-records); pin-copies skips any file git check-attr marks: an existing git mechanism, declared where the files live, no list in rhizoid or the graph. Ranked before pin-table-coverage. Proof: a fixture where a copy in a marked file is skipped and an unmarked copy is still found. Done in rhizoid v0.3.7 (PR #45): Repos::marked reads git check-attr --source at the graph's revision (git 2.40+; a global attributes file never counts), its paths written beside the read so 5000 records never stall. Followers still have to add their .gitattributes lines.

Opened
: 2026-11-23

Rank
: 4


<a id="graph-check-verb"></a>
### rhizoid check --graph: whether this version can read a graph, so a graph never lands ahead of its host

Status
: done

Note
: The rhizoid lane coordinator, 2026-11-23: docs' graph gained [[pins]] and the lab host's rhizoid 0.3.6 refused it (unknown field pins); the hourly timer would have broken had the graph landed first. Decided: keep refusing unknown fields (an old rhizoid that ignored one could move a pin it does not own) and add a parse-only verb. Done in rhizoid v0.3.9 (PR #49): rhizoid check [--graph FILE], declared through argenv, reads and checks every edge, moved_by, [[pins]] and [bump] with no clones and no network; 0 with readable=yes and the edges counted, 2 naming a field this version does not know. docs' CI runs it with the version lab.toml pins - from v0.3.9 on, since older versions have no check verb. Proof: an unknown field (top-level or in an edge) and bad values exit 2 naming them; docs' graph at origin/main passes.

Opened
: 2026-11-23


<a id="gated-bump-draft-pr"></a>
### A bump whose gate failed is a draft pull request the follower's people see

Status
: done

Note
: Decision 2026-11-23-every-pin-one-pushed-mover (8). Done in rhizoid v0.3.10 (PR #51): the draft's body holds the gate's argv, exit and its last 40 lines (each cut, indented); only a release follows a pin's branch prefix, so node never closes node-20's; a close that fails ends the run 1 (pin.N.replace_error); a pushed branch whose draft could not be opened waits for a hand. Proof: a fixture whose gate fails gets a draft carrying the gate output and nothing on main; a second run opens nothing; a newer release closes the old pull request and opens one.

Opened
: 2026-11-23


<a id="gate-output-whole"></a>
### bump keeps a failed gate's whole output: all in the report, head and tail in the draft

Status
: done

Note
: The rhizoid lane coordinator, 2026-11-23: the 12:04 gate failure on the lab (lpoco-manifest in lab-tools, cargo test exit 101) did not reproduce (docs #815), and its cause is unknown because only the gate's last line survived. Done in rhizoid v0.3.11 (PR #53): pin.N.gate.output holds every line (the key repeated, in order; a carriage return keeps a line's last state); the draft's body holds all of it under 60 KB, else its head (a third) and tail (two thirds) and how many lines were left out between. Proof: a gate printing 20000 lines gives a body under GitHub's limit with head, tail and the omitted count, and a report with all 20000 lines.

Opened
: 2026-11-23


<a id="build-reference-edge"></a>
### A [[reference]] edge: a fixed tag of a source read beside the work, checked by status, never merged or moved

Status
: done

Note
: Decision 2026-11-23-reference-edge. Fields repo, name, url, ref, commit, tag, why (depth optional); rhizoid check knows it. status reference check: current / behind (with the fetch command) / moved-by-hand; status --fetch fills a missing tag only. bump, update, send-back ignore it; assemble refuses a reference tag as base or entry; name-scheme accepts it. First users: walleye's Android kernel (reference/android-walleye/BUILD) in linux-phone-oco/linux, then surya's vendor kernel. Proof: fixtures for each status verdict, --fetch filling a missing tag and leaving a present one, assemble refusing a reference base; docs' graph with walleye's edge reads current on the lab once fetched. Done in rhizoid v0.3.13 (PR #57). Reviewed by the programmer subagent, which found and had fixed: a ref with : or + is a refspec that could write or move a ref of the clone (ref and tag are now plain ref names), an uppercase commit could never match (lowercase only), the printed fetch was unquoted (each value quoted, update-ref create-only), FETCH_HEAD could be overwritten by another fetch (a private ref instead), no submodules and https/ssh/git/file only, a non-commit tag read as itself, and assemble now also reads rhizoid.graph.toml here when no --graph is named. Proof: fixtures for each verdict; a real-git test where --fetch makes a missing tag, refuses a branch that moved on, and leaves a moved tag where it is; assemble refusing a reference base and entry. Left: docs' graph with walleye's edge reading current on the lab once fetched (docs' graph has no [[reference]] yet).

Opened
: 2026-11-23

Rank
: 1


<a id="bump-moves-layer-pins"></a>
### rhizoid bump moves a [[layer]] pin, the device layer, like a tool or slice pin

Status
: open

Note
: Seen (linux-phone-oco docs row device-layer-pin-bumped-by-rhizoid, docs #1164): google-walleye-lab's devicebase.toml stayed at docs 0.18.0 while docs reached 0.21.0. Its last move was a hand run of ideal-knowledge-base's bin/follow.sh, and walleye's proven-list re-judge sat blocked two turns (walleye now moves it by hand, its row walleye-device-layer-to-docs-0-21-0). The edge is declared: docs' rhizoid.graph.toml [[layer]] pin=devicebase.toml, owner linux-phone-oco/docs, part device-layer/tables.toml, marker device, followers surya-lab, google-walleye-lab, device-template. Why (read on v0.3.13): graph.rs Layer has no moved_by, and commands/bump.rs never reads graph.layers; only status and check do. So decision 2026-11-23-every-pin-one-pushed-mover (every pin names one pushed mover) missed the layer kind: it has no mover at all, and the hourly rhizoid-bump timer passes it by. The fix: Layer gains moved_by (default rhizoid-bump); bump now moves a behind layer pin to the owner's latest tag_prefix release and lays the marked part as that release gives it (the same bytes follow.sh lays; the follow conformance test covers the part), with Cargo-style gate and land as for a tool; pin-one-copy applies. Proof: a fixture graph with a [[layer]] whose follower is two releases behind - bump now moves the pin and the marked part in one commit and the follower's status is current; then on the lab the rhizoid-bump timer lands surya-lab's and device-template's devicebase.toml by itself (walleye's is already moved by hand), and status shows no layer behind longer than one hour. Ranked 1: the open queue held nothing ranked, and a blocked lab is the weakest link.

Opened
: 2026-12-01

Rank
: 2


<a id="zed-integration-cutting"></a>
### Zed as an integration cutting: grenudi/zed tracking zed-industries/zed's stable release tags, our changes as topics assembled onto each release

Status
: open

Note
: Source: research rust-ide (2026-12-02), sent to the rhizoid lane. The author's word, 2026-12-02 (marshall-oco turn-2026-12-02-zed-through-our-rhizcut; ideal-agent decision 2026-12-02-zed-through-our-rhizcut). rhizoid add zed-industries/zed --patches integration, an [[integration]] edge, and an assemble list whose base is a stable tag (vX.Y.Z). The first topic is the Zed side of ACP PR #2154 (LSP proxy). The fork is made: the author said yes on 2026-12-02 ("1 yes"), and the Top made https://github.com/grenudi/zed (a public fork of zed-industries/zed, default branch main). He also allowed Zed to be built and installed on the lab as a user build. Nothing waits on his word now. Measured: a stable minor every Wednesday and 1-3 patches a week (12 stable tags 2026-10-14..11-25; v1.30.2 latest); the repository is about 564 MB. Proof: an assembled tag on a stable release that builds.

Opened
: 2026-12-02

Rank
: 6


<a id="integration-follows-releases"></a>
### An integration cutting that tracks fast releases carries its topics onto each new release by itself: merged with rerere, assembled, stopped and reported on a conflict

Status
: open

Note
: Source: research rust-ide (2026-12-02), sent to the rhizoid lane. Today, for an integration cutting tracking releases, update leaves rebasing the topics onto the newest release to the lane. Zed's weekly minor and 1-3 patches a week are too fast for hands. Wanted: on a new stable tag (at most daily, on a timer like rhizoid-bump), assemble the list onto it, with rerere replaying known resolutions as assemble already does (rerere-resolved), then tag and report. A conflict leaves the last good tag in place. Proof: a Zed stable release followed with no hand.

Opened
: 2026-12-02

Rank
: 7


<a id="bump-follows-assembled-tags"></a>
### bump moves a pin to an integration cutting's newest assembled tag, as it does to a cut tag

Status
: open

Note
: Source: research rust-ide (2026-12-02), sent to the rhizoid lane. The composed IDE's repository pins the assembled Zed tag that its nix expression builds. bump reads versions and RELEASE-cut.N tags of one-branch cuttings, not assembled int/{name}/{list}/{base}/{n} tags (checked on v0.3.13). Proof: rhizoid-bump moves the IDE repository's pin to the newest assembled tag.

Opened
: 2026-12-02

Rank
: 8


<a id="carried-topic-names-its-rejection"></a>
### A topic upstream rejected stays in the assemble list as carried, naming its upstream item, and status shows carried apart from on-its-way

Status
: open

Note
: Source: research rust-ide (2026-12-02), sent to the rhizoid lane. The author: rejected changes must stay without colliding with upstream updates. What exists (v0.3.13): assemble marks an entry already-in when the base holds it, so an accepted topic drops out by itself; send-back --fork prints carried-in=ID/BRANCH for the caller's upstreams record; tad q carried is linux-phone-oco docs' query over that record, not rhizoid's. What is missing: an assemble entry naming its upstream item (a PR and its state), so a rejected topic reads as carried (kept at every release), and status telling carried apart from on-its-way. Proof: a list with one carried and one accepted topic, assembled onto a new release.

Opened
: 2026-12-02

Rank
: 9


<a id="send-back-as-pull-request"></a>
### send-back for an upstream that takes GitHub pull requests: a topic drafted as a PR branch on the fork against upstream's main, with its range-diff since the last

Status
: open

Note
: Source: research rust-ide (2026-12-02), sent to the rhizoid lane. send-back drafts a mail series, which is a kernel's way. Zed and ACP take pull requests. rhizoid never opens the PR: the author opens it, since nothing goes upstream without his word. Proof: a Zed topic's draft PR branch, opened by the author.

Opened
: 2026-12-02

Rank
: 10


<a id="follow-lays-base-in-folder"></a>
### rhizoid follow lays a base in a folder, named by the root idealkb.toml's base key (tad.toml's), as idealkb's follow.sh now does

Status
: done

Note
: Seen 2026-12-03 on rhizoid PR #60 (a settings file only): CI's 'Follow agrees with idealkb's follow.sh' clones ideal-knowledge-base main, and its bin/test-follow.sh now fails with rhizoid standing in: 'a base in a folder is laid in that folder, its pin at the root' / 'the file was not laid in the base folder' (crates/rhizoid-cli/tests/follow_agrees.rs:323). idealkb added it in #121 (968c7a7d, 2026-12-02: a base may live in a folder, named by base = in the root idealkb.toml) and #123 (76e07363: the base key is tad.toml's, tad 0.8.0). main's last push CI (12fac4b, 2026-11-23) was green, so every rhizoid change fails this check until follow learns it. Ranked 1: it blocks every landing, the layer pin included. Proof: the CI step green against idealkb main. Done 2026-12-03 in rhizoid v0.3.14: follow finds the base folder as idealkb's bin/base-dir.sh does (the first base = "FOLDER" line of the root tad.toml, read as bytes; the root when none; a folder outside the repository or not there refused with base-dir.sh's words, exit 2) and lays the files there, the pin at the root (PR #61). follow_agrees compares eleven new scenarios with follow.sh v0.32.0 byte for byte and runs idealkb's test-follow.sh with rhizoid standing in; CI now clones idealkb at v0.32.0 (PR #62, decision 2026-12-03-ci-pins-idealkb). Left: a base folder that exists but cannot be entered (mode 000) ends follow.sh 2 at its cd and rhizoid later with 1.

Opened
: 2026-12-03

Rank
: 1


<a id="pin-copy-refusal-tells-history-apart"></a>
### A pin-copies refusal names each copy's way out: a second pin is moved, history is marked rhizoid-records where it lives

Status
: open

Note
: From orchestration via the Top, 2026-12-04: rhizoid-bump refuses walleye's osfact pin over research/walleye-bootimage/2026-12-02-proven-2/pack-0.31.0.sh.txt:3 (beside device.toml:459), and surya-lab's lpoco-attended pin over procedures/attended-session.rs:20. Looked first (v0.3.15): the mechanism exists. pin-copies-skip-records (v0.3.7, #45) skips any file the follower's own .gitattributes marks rhizoid-records. google-walleye-lab marks data/** and docs/** but not research/**, and surya-lab has no .gitattributes. surya's line 20 is a real second pin: the rust-script header's lpoco-attended tag beside its steps crate (orchestration's attended-pin-is-one-pin), so it is surya's to move. The sign is rhizoid's: bump.rs:153 says only 'move every copy to one place, then bump', so a follower with dated history is told to edit its history. Wanted: the refusal, and status's pin-copies line, list each copy's file:line and say both ways: a second pin is moved to the pin file, or history is marked (PATH rhizoid-records in that repository's .gitattributes). Rejected: rhizoid skipping research/ by name, or a history list in the graph. Decision 2026-11-23-every-pin-one-pushed-mover (5) keeps the mark where the files live, with no list in rhizoid or the graph. Followers' lines (walleye: research/** rhizoid-records) are each lab's own change, filed for them by orchestration. Proof: a fixture with one copy in an unmarked dated file, where the refusal names the file:line and the mark line. Amended 2026-12-04 on orchestration's wider proposal (rhizoid counts only a line a build or run reads, never a comment or research/): decided no. rhizoid finds a copy by the tag name in any file. Knowing which lines a build reads, or what a comment is, would need one parser per file kind, and a commented-out pin line is exactly the copy that misleads the next reader. History belongs in records: a whole file of history (research/, a fixture of a past image) is marked rhizoid-records where it lives; a version word in a live file's comment (walleye's device.toml and tests/host) is history in the wrong place, moved to a record or dropped. So walleye queues its row to drop or move those version words, once, and they do not come back with a bump. Rejected: comment-aware matching (per-language parsing, hides commented-out pins); counting only files a build reads (rhizoid cannot know it).

Opened
: 2026-12-04

Rank
: 1


<a id="assemble-carries-sibling-topic-resolutions"></a>
### rhizoid assemble carries a resolution for sibling topics that change neighbouring lines of one board file, with no topic remade

Status
: open

Note
: From linux-phone-oco docs row rhizoid-assemble-carries-sibling-board-topic-resolutions (docs #1265), raised by walleye's coordinator: topic/walleye-ufs had to be remade and force-pushed (old tip archive/walleye-ufs-154117b633db, google-walleye-lab #1864) because it met the panel and touch topics in the board file. topic/walleye-nfc and topic/walleye-modem both append at its end and will meet it before NFC and the modem join the proven base. What exists (v0.3.15): assemble merges with rerere on and marks an entry rerere-resolved when a recorded resolution replays (git_cli.rs share_rerere, rhizoid's home). Not known yet: why the ufs case needed a remade topic, whether no resolution was recorded, the record was not where assemble ran, or the resolution was never carried with the list. The builder reads google-walleye-lab #1864 first. Proof (docs' row): rhizoid's test, failing first: two topics appending at the same board file's end assemble with the recorded resolution, without a force-pushed topic.

Opened
: 2026-12-04

Rank
: 5


<a id="bump-names-the-revision-it-read"></a>
### bump names, on each line, the revision and fetch time it read the pin and the source's tags at, and never acts on an unfetched read

Status
: open

Note
: From orchestration via the Top, 2026-12-04: a bump read walleye's osfact pin as 0.31.0 with 'latest 0.33.0' while walleye's main pins 0.38.0 (bin/install-osfact.sh); orchestration closed the stale google-walleye-lab #1812 (branch rhizoid/bump/osfact-0.31.1, opened 2026-12-02 17:08). Looked first: the rhizoid-bump unit always runs bump now --fetch --land on the graph read from origin/main; without --fetch, bump reads each clone as it is, saying nothing of its age. walleye's main moved 0.31.0 -> 0.38.0 only on 2026-12-04 02:34, by hand inside a feature PR (#1879), and lab-tools tagged osfact-v0.37.x and v0.38.0 meanwhile. So not known yet: whether that read was a hand run without --fetch on a stale clone, a fetch that failed, or a correct read made before main moved, with the PR left open after. Wanted either way: each bump and status line names the commit and fetch time it read (pin and source tags), and bump now refuses to push from a clone not fetched in this run. Proof: a fixture whose follower clone is behind its origin: bump now without --fetch refuses and names the stale revision; with --fetch it moves the pin from origin's main. Evidence 2026-12-04 (journal of rhizoid-bump.service on the lab host): orchestration saw 'osfact pinned 0.38.0, latest 0.38.0, current' and osfact-v0.39.0 tagged about 04:57 CET (lab-tools #776). The run that printed it started 04:01:22 CET and finished 04:29:49; the tag's time is 03:57:14Z = 04:57:14 CET, so that read was right when made, not stale. The next run started 04:58:56, after the tag. Two signs remain: a report with no read time looks stale once a release lands after it (what this row fixes), and one run takes about 28 minutes, longer than a reader expects of an hourly mover.

Opened
: 2026-12-04

Rank
: 3


<a id="bump-runs-a-source-migration"></a>
### bump carries a breaking release: the source's own migration, declared on the edge, runs in the bumped worktree before the gate

Status
: open

Note
: Seen 2026-12-04 (orchestration via the Top): lpoco-lab 0.60.0 renamed [install.lease] in device.toml, a breaking manifest change. walleye's check (its pinned lpoco-lab and the newest both read device.toml) refused every PR, and rhizoid could not move the pins, because a bump only rewrites the version. So one walleye builder PR moved both pins (lpoco-lab and osfact 0.39.0) by hand with the rename, on orchestration's word, as a one-time exception to 'only rhizoid moves pins'. Each breaking release of a source will bring the same exception back. Proposed (for the builder to look around first): a [[tool]] edge may name migrate = argv, as it names gate; bump now runs it in the bumped worktree after writing the new version and before the gate, so the content change and the pin land in one commit through the follower's checks, and a failing migration leaves a draft PR as a failing gate does. The migration is the source's to ship (e.g. a lpoco-lab subcommand that rewrites the manifest), not rhizoid's to know. Proof: a fixture whose source's new release renames a key, where bump now with migrate moves the pin and the key in one commit and the gate passes.

Opened
: 2026-12-04

Rank
: 4


<a id="bump-push-rejection-ends-one-pin"></a>
### A push GitHub rejects ends that one pin's bump, named with git's reason, and the run goes on to the other pins

Status
: open

Note
: Seen 2026-12-04 (rhizoid-bump.service on the lab host, run 04:58:56-05:17:11 CET): pushing rhizoid/bump/lpoco-bringup-0.60.0 to google-walleye-lab got '! [remote rejected] ... (failed)', and the unit exited 1 ('Failed to start'), where decision 2026-11-23-every-pin-one-pushed-mover has a run end 0 past standing refusals and leave a failed pin as its own report. Why GitHub rejected it is not known yet (a ruleset, a workflow-file push without the scope, or a transient failure); git said only '(failed)'. The same run read osfact as pinned 0.38.0, latest 0.39.0, refused over device.toml:498 (walleye's research/ copies are no longer counted). lpoco-lab 0.60.0 is breaking (see bump-runs-a-source-migration), and walleye moves it by hand this once. Wanted: a rejected push is that pin's state (push-rejected, with git's whole stderr) and the run continues and exits as for a refusal. Proof: a fixture remote with a pre-receive hook that rejects one branch; the other pin lands and the run exits 0.

Opened
: 2026-12-04

Rank
: 11


<a id="pin-kind-submodule-gitlink"></a>
### A pin kind for a git submodule: the gitlink at a path, read by status and moved by bump to a tag's commit

Status
: open

Note
: Raised 2026-12-08 by the builder ra-fork-submodule (grenudi/rust-lowering-chains-lensed): it consumes a new cutting grenudi/rust-analyzer as a shallow git submodule pinned by its gitlink. On v0.3.15, a [[tool]] pin is only a TOML key or a line in a file, so status cannot read that pin and bump cannot move it. Wanted: a pin kind naming a submodule path; status reads the gitlink (git ls-tree at the graph's revision) and names the tag it points at; bump moves it to the newest tag's commit (git update-index --cacheinfo 160000, .gitmodules unchanged) in one commit through the follower's checks; pin-copies looks for the tag name as it does today. Proof: a fixture follower with a submodule at a cut tag that bump moves to the next one.

Opened
: 2026-12-08

Rank
: 12


<a id="cuttings-take-dated-release-tags"></a>
### A cutting tracks a source whose releases are dated tags (2026-12-07), not dot-separated version numbers

Status
: done

Note
: Raised 2026-12-08 by the builder ra-fork-submodule: rust-lang/rust-analyzer tags its releases by date (2026-12-07). rhizoid v0.3.15's cut_order parses a release as dot-separated numbers, so such a release cannot be cut-tagged (RELEASE-cut.N) or ordered. Wanted: an edge names how its releases order (a tag pattern; dates YYYY-MM-DD compare as dotted numbers once read with - as the separator), and cut tags, status and bump all use it. Proof: rhizoid add rust-lang/rust-analyzer in branch mode, refresh to a dated release, and a cut tag 2026-12-07-cut.1 that status reads as current.

Opened
: 2026-12-08

Rank
: 13


<a id="consumer-builds-against-cutting-worktree"></a>
### A consumer builds against a cutting's worktree before a cut tag exists: a local Cargo patch that rhizoid writes, status reads, and the commit never carries

Status
: done

Note
: Raised 2026-12-08 by the builder ra-fork-submodule (grenudi/rust-lowering-chains-lensed), which consumes the cutting grenudi/rust-analyzer as a Cargo git tag that rhizoid writes. For a live edit loop it needs to build against the cutting's worktree (AGENT_WORKTREES/rust-analyzer/rhizoid/NAME) before any cut tag exists. On v0.3.15, rhizoid makes worktrees (assemble, cuttings) but says nothing about how a consumer points its build at one. Wanted: a verb that writes, and one that removes, a [patch."https://github.com/grenudi/rust-analyzer"] path override in the consumer's .cargo/config.toml (Cargo reads [patch] from config since 1.56), kept out of the commit (the consumer's .gitignore or .git/info/exclude). status shows a live override as its own state (patched-to-worktree), never current, so nothing lands while one is in place. Proof: a fixture consumer built against a worktree change, with status naming the override; after removal, bump moves the Cargo tag to the cut tag made from that change.

Opened
: 2026-12-08

Rank
: 14


<a id="use-tag-restores-cargo-lock"></a>
### use-tag leaves Cargo.lock as it was before use-worktree, so cargo --locked passes right after it

Status
: done

Note
: Seen 2026-12-08 by the builder ra-fork-submodule (grenudi/rust-lowering-chains-lensed #6, first user of v0.3.16's use-worktree): after rhizoid use-tag grenudi/rust-analyzer, Cargo.lock still names the worktree path, so cargo --locked refuses until some cargo command relocks. The README says Cargo.lock changes while the patch is on, but use-tag removes only its [patch] section. Wanted: use-tag also gives Cargo.lock back as the pinned tag resolves it (e.g. use-worktree keeps the lock it found and use-tag puts it back when the pin is unchanged, else cargo update -p for the patched packages), and status names a lock that still points at a worktree. Proof: the use-worktree loop test ends with cargo build --locked passing after use-tag. Source: report b-rlcl-rfs2--builder--rust-lowering-chains-lensed--ra-fork-submodule-report.md (Top's notes).

Opened
: 2026-12-08

Rank
: 15


<a id="changelog-without-a-template"></a>
### release-plz writes rhizoid's changelogs in its own form: no cliff.toml, no User-Facing footer

Status
: done

Note
: Taken from argenv's decision 2026-12-08-changelog-without-a-template (grenudi/argenv #64, ff6a9e7), sent by argenv's lane owner for the author's wish that changelogs be simple and alike across our repositories. In rhizoid: delete cliff.toml (a copy of argenv's since the first commit) and changelog_config from release-plz.toml; drop the User-Facing footer from CONTRIBUTING.md (about line 37) and AGENTS.md (line 36); the root CHANGELOG.md becomes a pointer to crates/rhizoid-cli/CHANGELOG.md, which carries rhizoid-core through changelog_include. Unlike argenv, rhizoid's tag v{{ version }} did match the template's tag_pattern v[0-9]*; check the next release PR's changelog section reads its range from the last vX.Y.Z tag. Proof: the next release PR's changelog is release-plz's own form with the right commits. Waits for the lane to resume (paused 2026-12-06).

Opened
: 2026-12-08

Rank
: 16


<a id="graph-and-lists-name-their-schema"></a>
### rhizoid.graph.toml and rhizoid.lists.toml name a schema generated from rhizoid's types

Status
: done

Note
: From ideal-agent's research data-schemas (grenudi/ideal-agent#197, merged); the author's go came 2026-12-08T20:48:20Z, relayed by the Top. Each project that writes data files generates the files' JSON Schema (draft-07) from its Rust types with schemars, commits it with a test that fails when the committed schema differs from the generated one, and names it on each file's first line by a raw GitHub URL at the producer's tag. In rhizoid: schemars 0.8 is already in the workspace (rhizoid-core module.rs derives JsonSchema for ModuleMetadata), so derive it for the graph's and lists' types, commit both schemas, and have rhizoid write and keep the first line naming the schema at the release's vX.Y.Z tag. Proof: the schema test, and a graph written by rhizoid that a draft-07 validator accepts against the named URL. Waits for the lane to resume (paused 2026-12-06).

Opened
: 2026-12-08

Rank
: 17


<a id="checks-declared-once"></a>
### rhizoid's checks are declared once, in a Makefile land-check that ci.yml only runs

Status
: done

Note
: From one-research's backlog item checks-declared-once (author's go 2026-12-09), asked by builder--ideal-agent--checks-declared-once; done already in ideal-agent #205, one-research #67, tad-engine, ideal-knowledge-base #154. In rhizoid: add a root Makefile whose land-check target runs ci.yml's 9 pull-request run steps in order (working-directory as cd DIR &&, cargo with --locked, tools such as the pinned idealkb installed under the cache, never ~/.local/bin, binaries under CARGO_TARGET_DIR); ci.yml keeps checkout and the toolchain action and runs only make land-check. pr-title.yml goes, since land checks titles itself. Proof: ideal-agent 0.3.110 checks-declared --root . --check prints nothing, make land-check passes, and it lands with land-local --route local. Recipe: checks-declared-once-for-owners.md in the Top's notes folder.

Opened
: 2026-12-09

Rank
: 18


<a id="follow-agrees-with-idealkb-036"></a>
### rhizoid follow agrees with idealkb 0.36.x, so the conformance pin can move past 0.35.0

Status
: done

Note
: Seen 2026-12-09: bump PR git-rhizoid/rhizoid#73 (idealkb-follow-conformance 0.35.0 -> 0.36.1) failed the follow_agrees test (build, test, lint). The PR was closed because #74 moved the pin into the Makefile (IDEALKB_VERSION); docs' graph edge is asked of orchestration. Wanted: find what idealkb 0.36 changed in follow and bring rhizoid's follow to agree with it, or file the disagreement for idealkb's owner if 0.36 is the one that is off. Proof: make land-check passes with IDEALKB_VERSION := 0.36.1.

Opened
: 2026-12-09

Rank
: 19


<a id="follow-agrees-covers-schema-lines"></a>
### rhizoid follow matches idealkb 0.36.2's schema line rule, and follow_agrees covers schema lines

Status
: done

Note
: From the after-landing review of git-rhizoid/rhizoid#80 (v0.3.20). (1) idealkb v0.36.2 changed follow.sh: the #:schema line is written only when the pin file is idealkb.toml and the source's origin is on github.com; otherwise none, and an unchanged line is not duplicated. rhizoid's follow must match, or the next bump to 0.36.2 fails follow_agrees. (2) crates/rhizoid-cli/tests/follow_agrees.rs has no scenario with an existing #:schema line, a missing trailing newline, a pin file other than idealkb.toml, or a non-GitHub origin; add them, compared with follow.sh byte for byte. (3) Drop the unreachable kept.is_empty() branch in rhizoid-core follow.rs name_schema. Proof: make land-check passes with IDEALKB_VERSION := 0.36.2.

Opened
: 2026-12-09

Rank
: 19


<a id="agents-md-owner-names-its-session"></a>
### rhizoid's AGENTS.md Owner line names the owner's session title

Status
: open

Note
: Decision 2026-12-09-one-lasting-owner-per-project (ideal-agent v0.3.114), relayed by the Top: each repository's AGENTS.md Owner line gives the owner's session title, modelled on ideal-agent's line 3. rhizoid's owner session is lc-gr-o--lane-coordinator--git-rhizoid--owner. Add to rhizoid's line 3, after (signing as git-rhizoid-builder.RUN): its session titled lc-gr-o--lane-coordinator--git-rhizoid--owner (decision 2026-12-09-one-lasting-owner-per-project). Land it with the next rhizoid change; it needs no release of its own.

Opened
: 2026-12-09

Rank
: 20


<a id="bump-moves-schema-lines"></a>
### rhizoid bump tracks a device.toml's #:schema lpoco-lab line as a pin and moves it with lpoco-lab's release

Status
: done

Note
: Upstream item rhizoid-schema-line-edge in linux-phone-oco/docs (docs #1337), from linux-phone-oco's orchestrator via the Top, 2026-12-13; ranked ahead of all other work. Seen: google-walleye-lab's device.toml first line names lpoco-lab's schema by version (0.60.0); rhizoid bump --only linux-phone-oco/google-walleye-lab lists no lpoco-lab pin, so it was moved by hand (docs #1336, 0.60.0 -> 0.60.5), against pins-by-rhizoid. Failing test first, in rhizoid's recipe test: with lpoco-lab's latest release newer than the #:schema line's version, rhizoid bump lists the follower's pin (kind schema-line) as behind, and bump now moves the line on a rhizoid/bump branch; for walleye's and surya's device.toml. Look first whether an existing line pin ([[tool]] with pin = device.toml and a line template holding {version} inside the URL) already does it - then the fix is docs' graph edge, for orchestration - or whether rhizoid needs a schema-line pin kind. Land with a release; tell the Top and the orchestrator its version.

Opened
: 2026-12-13

Rank
: 0


<a id="edge-writes-tag-commit"></a>
### A [[tool]] edge also writes the commit under the tag it moves to, so a rev-and-version pin moves in one bump

Status
: done

Note
: Raised 2026-12-13 by b-lm-o--builder--lab-machine--owner (lab-machine decision 2026-12-13-land-pin-moves-by-rhizoid, lab-machine #278; a gate script writing rev was rejected as bending around the gap). lab.toml [tools.land] holds rev = commit and version = 0.3.123, both from grenudi/ideal-agent's annotated tag v0.3.123; graph.rs gives an edge one key or one line, and no way to turn a tag into the commit under it (peeled, not the tag object). Same reason docs' graph lists land, nfpm and shellcheck unpinned. Wanted: an edge field such as rev_key = tools.land.rev filled with the commit under the new tag, or a {commit} placeholder in value/line; status reads both and calls the pin behind if either differs. Failing test first in tests/bump.rs: a follower with rev and version at an older tag lists behind, and bump now moves both in one commit. Then the orchestrator lands the land edge in docs.

Opened
: 2026-12-13

Rank
: 0


<a id="assemble-test-stays-steady"></a>
### rhizoid's tests that git init in a temp folder pass every run, not only on a rerun

Status
: open

Note
: Seen twice: 2026-12-13 assemble.rs a_list_whose_base_or_entry_is_a_reference_tag_of_the_graph_is_refused failed once on a parallel git init template copy; 2026-12-23 send_back.rs failed in CI on release PR #102 when git init found a file already in its temporary folder; both passed on rerun. Wanted: find what parallel tests share (a temp path, git's template dir, HOME) and give each its own, so land-check and CI never need a rerun. Proof: assemble and send_back pass 50 runs in a row under cargo test's default parallelism.

Opened
: 2026-12-13

Rank
: 20


<a id="graph-names-its-rhizoid"></a>
### A graph names the rhizoid it needs, so an older host refuses it by that name instead of an unknown field

Status
: open

Note
: Seen 2026-12-13 by b-lm-o--builder--lab-machine--owner: rhizoid's graph types deny unknown fields, so when v0.4.0 added rev_key, a graph using it breaks every host still on 0.3.21 with a parse error; lab-machine moved its host's rhizoid by hand first (lab-machine #279). Each new edge field repeats this. Wanted: the graph's top level names the least rhizoid it needs (e.g. requires = "0.4.0"), read before the edges, so an older rhizoid says which release to move to; rhizoid writes or checks it when a graph uses a field newer than it says; and a release that adds a graph field says in its notes that hosts move first. Ask docs' owner to add the line to rhizoid.graph.toml once released. Proof: a test where a graph requiring a newer rhizoid is refused naming the version, and one where a graph using rev_key without requires is flagged by check.

Opened
: 2026-12-13

Rank
: 1


<a id="edge-moves-schema-copies"></a>
### A [[tool]] edge declares its tag's #:schema copies in a follower, and a bump moves them all together

Status
: done

Note
: Asked 2026-12-23 by o-lpoco-o--orchestrator--linux-phone-oco--owner on the Top's word. The schema practice puts the producer's tag in every data file's #:schema line (surya-lab's parts/*.toml name osfact's tag), but rhizoid's pin-copies refuse a bump when the tag is also written elsewhere, and one edge per file fails too since each counts the others as copies. Proposed shape: copies = [{ file = "parts/*.toml", line = '#:schema .../osfact-v{version}/...' }] on the edge, each copy held to its line template; status reads every copy and calls the pin behind if any differs; bump now writes the pin and all copies in one commit; a mention outside the declared copies still refuses. Surya drops its parts' #:schema lines meanwhile, with a note naming this item. Failing test first in tests/bump.rs (a follower with a pin plus two parts copies at an older tag lists behind, bump now moves all three; a stray undeclared copy still refuses). Release, then tell the orchestrator so surya restores its lines and docs' edge gains copies.

Opened
: 2026-12-23

Rank
: 0


<a id="edge-moves-checksums"></a>
### A [[tool]] edge also moves the checksums of the release it moves to, so a sha-pinned tool can ride the timer

Status
: done

Note
: Done 2026-12-24: rhizoid v0.7.0 (PR #123; release PR #124, tag commit a3bbcf5). A [[tool]] edge takes sha256 = [{key|line, asset|path}] and bump moves the sums with the version in one commit (decision 2026-12-24-a-tool-edge-moves-its-sha256; tests in crates/rhizoid-cli/tests/sha256.rs). Against surya-lab origin/main all five sums of procedures.surya-pack-root match osfact-v0.61.0. Left: orchestration adds the osfact edge to docs' graph once every host runs v0.7.0 (unknown fields are refused), and surya-lab marks data/** and docs/** rhizoid-records first, or bump refuses the edge for osfact-v0.61.0 written in data/backlog.json and docs/backlog.md.

Opened
: 2026-12-23

Rank
: 1


<a id="follows-idealkb-0451"></a>
### rhizoid follow agrees with idealkb 0.45.1, so the conformance pin moves past 0.36.3

Status
: done

Note
: Raised 2026-12-23 by the Top: rhizoid-bump's pin idealkb-follow-conformance 0.36.3 -> 0.45.1 (git-rhizoid/rhizoid#101, replacing #100) fails land-check with make Error 101, a failing Rust test, two rounds running; rhizoid is the one follower that ends the round failed. New in idealkb since 0.36.3: marked generated pages, Takes-out in a pin's commit, and a base's own fields outside the markers. Wanted: read the failing test, decide which side is right; rhizoid's follow matches idealkb's follow.sh, or a gap in idealkb's conformance goes to b-ikb-o--builder--ideal-knowledge-base--owner; then land the pin (on #101 or superseding it) and release.

Opened
: 2026-12-23

Rank
: 0


<a id="bump-round-holds-repeats"></a>
### A follower whose bump fails the same way round after round becomes one open item, not a failed round

Status
: done

Note
: Asked 2026-12-23 by the Top: one follower's failing bump PR (rhizoid's own idealkb pin, #100, #101, #107) made every hourly rhizoid-bump round end failed, though all other pins landed. Done 2026-12-24: rhizoid v0.6.0 (git-rhizoid/rhizoid PR #113, release PR #114, tag commit 94183d8, x86_64 binary and sha256 attached). The record is the bump pull request itself: a failing bump writes its reason (one line) and commit in the PR body. A later failure of the same pin alike is held, names why and the PR, and fails no round. The same release is tried again on the same branch and PR only once the follower's main has moved; a branch someone added to is left alone. Open bump PRs of a pin that is current are closed. The builder stopped at the usage limit after the release; its report was not given, the release was read back by the lane.

Opened
: 2026-12-23

Rank
: 2


<a id="bump-commit-takes-out"></a>
### bump's slice commit names what it removes in Takes-out lines, as idealkb's update-pins.sh does

Status
: done

Note
: Seen 2026-12-23 by the builder of follows-idealkb-0451 (v0.5.1): rhizoid bump's slice commit wrote no Takes-out: lines, so land's stale-tree guard could refuse a bump that removes followed lines or files (#! remove = FILE, a generic file dropped). Done 2026-12-24: rhizoid v0.5.3 (git-rhizoid/rhizoid PR #106, release PR #108, tag commit 0752bd4, x86_64 binary and sha256 attached). A slice bump's commit names what it takes out on Takes-out: PATH lines, matching idealkb's update-pins.sh. Proof: a test where a slice bump removes a followed file and the commit message names it.

Opened
: 2026-12-23

Rank
: 1


<a id="assemble-base-only"></a>
### rhizoid assemble accepts a list with no entries: the tag is made on the base commit, and --reproduces works as for any list

Status
: done

Note
: From linux-phone-oco orchestration, 2026-12-23, under docs decision 2026-12-23-one-lab-layout-and-the-flow-to-the-default: a phone's first proven kernel is its base alone; surya's proven/1 is exactly that, to be tagged int/surya/proven/fd78d17954a8/1, and its piece 96-composed-base waits on the tag. Until v0.5.1 assemble refused it (list NAME has no entries). Done 2026-12-23: rhizoid v0.5.2 (git-rhizoid/rhizoid PR #104, release PR #105, tag commit a24152c, x86_64 binary and sha256 attached). entries = [] assembles to the int/ tag on the base commit, its tree the base's; --reproduces compares as for any list; an unchanged empty list makes no new tag. The entries key must be written, even empty. Proof: crates/rhizoid-cli/tests/assemble.rs, the bare list fixture.

Opened
: 2026-12-23

Rank
: 1


<a id="tests-leave-no-temp"></a>
### rhizoid's tests remove the temp folders they make

Status
: open

Note
: Seen 2026-12-23 by builder b-gr-abo (assemble-base-only): hundreds of fixture folders from rhizoid's test runs had piled up in $AGENT_BUILD/tmp, about 450 MB left in /home/mll/.cache/agent-build/77030b/tmp. Wanted: each test's fixture repositories and worktrees removed when the test ends, pass or fail (a guard dropped at scope end), so a run leaves nothing behind. Near assemble-test-stays-steady (the same git init temp folders). Proof: a full cargo test run leaves the temp folder as it found it.

Opened
: 2026-12-23

Rank
: 4


<a id="assemble-merges-tested"></a>
### assemble merges a known-good entry's tested commit, not its branch tip, and refuses when that commit is not on the branch

Status
: done

Note
: From linux-phone-oco orchestration, 2026-12-24, found by walleye's proven/6 builder (google-walleye-lab #2216): a proven kernel tag must hold exactly what was tested; until v0.5.3 assemble merged a known-good entry's branch tip. Done 2026-12-24: rhizoid v0.5.4 (git-rhizoid/rhizoid PR #109, release PR #110, tag commit f15b239, x86_64 binary and sha256 attached and checked). A known-good entry merges its tested_commit; the branch must hold it (tip or ancestor, local over origin's), else nothing is made and the refusal names entry, commit and tip. Trying entries merge the tip. entry.N.sha names the merged commit. A tip moving past the tested commit makes no new tag. status reads a known-good entry against its tested commit: an older tag holding an untested tip is behind; not-known-yet when the clone lacks the commit or is shallow. All ten known-good entries of walleye's proven list had their tested commit at the tip, so none moved. Left: row assemble-stacked-entry-untested; no test yet for the not-known-yet cases.

Opened
: 2026-12-24

Rank
: 1


<a id="follows-idealkb-0454"></a>
### rhizoid follow refuses an absolute or .. name as idealkb 0.45.2+ follow.sh does, and the pin moves to 0.46.1

Status
: done

Note
: The hourly bump PR git-rhizoid/rhizoid #107 (idealkb pin 0.45.1 -> 0.45.4) failed follow_agrees: since idealkb v0.45.2 follow.sh refuses a listed or removed name that is absolute or holds .. with exit 2, while rhizoid follow laid /q.sql under the base and ended 128 on ../outside.sh. Done 2026-12-24: rhizoid v0.5.5 (PR #111, release PR #112, tag commit 169d22b, binary and sha256 checked); #107 closed for #111. rhizoid follow refuses those names on stderr with exit 2 and lays or removes nothing; the Makefile pin is IDEALKB_VERSION := 0.46.1 (from 0.45.2 to 0.46.1 the refusal is follow.sh's only change). follow_agrees matches output, exit and files over seven refusal cases, and idealkb's test-follow passes with rhizoid standing in. Left: row follow-remove-comment-escape.

Opened
: 2026-12-24

Rank
: 1


<a id="bump-takes-out-root-installs"></a>
### bump names bin/install-ikb.sh and bin/install-tad.sh at the repository root on Takes-out lines, as idealkb 0.46.1 does

Status
: open

Note
: Seen 2026-12-24 by the builder of bump-commit-takes-out (v0.5.3), which matched idealkb's pin-takes-out.sh: that script put the base folder in front of bin/install-ikb.sh and bin/install-tad.sh, though follow.sh lays them at the repository root, so a base in a subfolder got no Takes-out line for them. idealkb fixed it in v0.46.1 (told by ideal-knowledge-base's owner; bin/test-pin-takes-out.sh covers a root base and a base in kb/). Wanted: rhizoid bump follows the same rule. Proof: a slice bump with the base in kb/ that changes an install script names it at the root.

Opened
: 2026-12-24

Rank
: 3


<a id="assemble-stacked-entry-untested"></a>
### An entry stacked on a later commit of a known-good branch cannot bring that branch's untested commits into a proven tag unseen

Status
: open

Note
: Left by assemble-merges-tested (v0.5.4): when a later entry's branch is built on a commit of a known-good branch past its tested_commit, merging the later entry brings those untested commits in. Also a tested_commit the base already holds merges nothing and reports already-in (stated in the README). Wanted: assemble names such commits (commits of a known-good branch past tested_commit that arrive through another entry) and refuses or reports them; and tests for status's not-known-yet cases (missing commit, shallow clone). Proof: a fixture with topic B stacked on topic A's untested C2 is refused naming C2.

Opened
: 2026-12-24

Rank
: 3


<a id="follow-remove-escape"></a>
### A #! remove line names one path and cannot delete outside the repository, as idealkb 0.46.2 follow.sh refuses

Status
: done

Note
: Done 2026-12-24: rhizoid v0.6.1 (PR #117, release PR #118, tag commit 4808a69, binary and sha256 checked); #116 closed for #117. rhizoid follow refuses as idealkb follow.sh since 0.46.2 does (the pin is 0.46.3): every #! remove value is checked, empty or holding a space refused, exit 2, nothing laid or removed. Stricter than follow.sh 0.46.3 in two places: a last removal line without a newline (its read drops it) and a #! pin = name that is absolute or climbs (rhizoid before v0.6.1 rewrote the version line of any file an absolute name gave). follow.sh 0.46.3 also deletes outside through a glob (#! remove = .*/out/file, dash); told to rhizoid-coordinator for idealkb. Left: row follow-follower-side-escapes.

Opened
: 2026-12-24

Rank
: 1


<a id="follow-side-escapes"></a>
### rhizoid follow does not write outside the repository or into .git through what the follower holds or a listed name, as idealkb 0.46.6 refuses

Status
: done

Note
: Done 2026-12-24: rhizoid v0.6.2 (PR #120, main aeda75c; release PR #121, tag commit b76732a; binary and its .sha256 agree with GitHub's asset digest); the hourly bump's #119 closed for #120. rhizoid follow agrees with idealkb 0.46.6 follow.sh in words, stream and exit 2, nothing laid (the pin is 0.46.6): pin and from never absolute or climbing, no listed or removed path inside .git, and no symlink at the pin or a listed or removed file or above it leading out; a dangling one is refused. Stricter on purpose, each with a test (README, follow): a dangling folder link, a path into the folder a .git link or file names, a folder where a file goes, a name ending in /, a removal starting with #, an empty unterminated removal; the pin is replaced as sed -i does and an unreadable one ends it. Left: what the review found follow.sh 0.46.6 still lets through was told to rhizoid-coordinator for idealkb's owner; a NUL in generic and non-ASCII spaces are still read differently; use_worktree's test temp folders can collide between parallel tests (one land-check run failed on it). Was: Found 2026-12-24 by the programmer reviewing follow-remove-escape, in rhizoid v0.6.1 and idealkb 0.46.3 alike unless said: a symlink the follower holds is followed (repo/link -> ../ext: a listed link/q.sql is written outside, #! remove = link/victim deletes outside); through a dangling symlink rhizoid writes where the shell cp refuses (rhizoid only); a listed .git/config (with #! from) writes the follower config. Other differences, none deletes outside: the shell globbed removal words (idealkb 0.46.5 set -f), [[:space:]] under bash in a UTF-8 locale is wider than ASCII, a NUL in generic. Re-filed from follow-follower-side-escapes for its name. idealkb fixed the shared ones in v0.46.6 (told by its owner): before laying anything, exit 2 - the #! pin name and #! from never absolute or ..; a listed or removed path with a .git component; a symlink at the pin or any listed or removed file, or in a folder above it, that resolves outside the repository. bin/test-follow.sh covers pin=../p.toml, pin=/tmp/p.toml, list=.git/config, a symlinked file and a symlinked folder. Wanted: rhizoid follow agrees with 0.46.6 byte for byte and the pin moves to it; the dangling-symlink case refused as cp does. Proof: follow_agrees on 0.46.6 with those cases; nothing written outside.

Opened
: 2026-12-24

Rank
: 1


<a id="slice-format-spec"></a>
### rhizoid specifies the slice format it follows, in one document beside its own tests, and follow_agrees retires

Status
: done

Note
: Decision 2026-12-24-rhizoid-is-the-one-follow. idealkb v0.47.0 (told by its owner 2026-12-24): bin/follow.sh is now a ten-line entry running the pinned rhizoid follow (bin/install-rhizoid.sh pins v0.6.2 and its sha256, installs to ~/.cache/idealkb/rhizoid-v0.6.2/); follow.sh as a shell implementation is gone, so follow_agrees would compare rhizoid with itself. Wanted: (1) follow_agrees's scenarios kept as rhizoid's own tests with the expected stdout, stderr, exit and tree written in them (taken from follow.sh 0.46.6 where they agreed, rhizoid's where rhizoid is stricter); the Makefile no longer clones idealkb for follow and the IDEALKB_VERSION edge is retired in docs' graph by its owner (say so to the lane); (2) docs/slice.md naming each rule - generic and its #! lines (remove, pin, marker, from), own, the marked part of AGENTS.md and tables.toml, a base in a folder, install scripts at the root, the refusals, exit codes 0/3/2/1/128, the said lines a caller parses (the base changed its generic part, had its own version) - each with the test that proves it. Proof: every rule names a test that exists; make land-check passes with no idealkb clone. DONE 2026-12-24 (git-rhizoid/rhizoid #125, v0.7.1): docs/slice.md and crates/rhizoid-cli/tests/follow/ (a test holds each rule to a test that exists); follow_agrees and IDEALKB_VERSION gone; make land-check passes with no idealkb clone. The bump's #122 closed. Left to docs' owner: retire the [[tool]] edge idealkb-follow-conformance in rhizoid.graph.toml.

Opened
: 2026-12-24


<a id="assemble-shares-its-list"></a>
### assemble --push shares the tag and every branch its list names, and status names a list entry or int tag that only the local clone holds

Status
: done

Note
: Done 2026-12-24: rhizoid v0.8.0 (#127; release #128, tag 33c257f). assemble LIST --push shares the tag, each entry's branch and a base that is the fork's own tag or a branch, to the clone's origin: create-only and atomic, a ref origin holds at another object is refused (both shas) and then nothing is pushed. status says local-only, with the git push, for a branch or int/ tag a newest tag's list names that origin lacks. A release tag as base is upstream's: neither pushed nor reported. Asked by walleye's coordinator for proven/6 (google-walleye-lab #2232).

Opened
: 2026-12-24

Rank
: 2


<a id="follow-says-its-own-name"></a>
### rhizoid follow speaks as itself: its refusals and the comment in a new pin do not name idealkb's scripts

Status
: open

Note
: Left by slice-format-spec (v0.7.1): the spec in docs/slice.md is general, but refusals still start with follow.sh: and the comment written into a newly made pin names idealkb's update-pins.sh for any source; kept so far for byte agreement with follow.sh, which is gone (decision 2026-12-24-rhizoid-is-the-one-follow). Wanted: the words name rhizoid follow and the source, changed together with the frozen tests and the spec. Before changing, ask idealkb's owner whether anything parses those words (update-pins.sh parses only the two said lines). Proof: the frozen tests and docs/slice.md with the new words; no idealkb script name in follow's output.

Opened
: 2026-12-24

Rank
: 5


<a id="local-only-every-tag"></a>
### status reports local-only for every int/ tag a clone holds, and a clone reached through a symlink matches its graph edge

Status
: open

Note
: Left by assemble-shares-its-list (v0.8.0, git-rhizoid/rhizoid #127): status checks only the newest tag of each list, so an older int/ tag only the clone holds is not reported; a clone reached through a symlink matches no graph edge, so assemble --push falls back to release tags starting with v. Wanted: every int/ tag of the scheme checked against origin; the clone path resolved before matching edges. Proof: a fixture with an older local-only int/ tag reported; a symlinked clone path finds its edge's release_prefix.

Opened
: 2026-12-24

Rank
: 4


<a id="tag-held-as-candidate"></a>
### An int/ tag held back as a candidate is data: status tells it from a forgotten one, and assemble --push refuses it until it is released

Status
: open

Note
: Asked 2026-12-24 by surya's coordinator after v0.8.0 reported int/surya/proven/fd78d17954a8/2 as local-only: it is local on purpose, a candidate being tried that carries the number because surya's health check reads it from the kernel's name; it is pushed only after it passes on the phone, else removed, so a pushed proven always means proven (the Top's rule). Today status reports it as drift for hours or days, the same as a forgotten tag. Wanted: a held candidate said as data, so status reports it as held (not drift, naming since when and why), assemble --push refuses to push it, and releasing it (after the pass) is one explicit step that --push then shares; a removed candidate leaves no record behind. Where the mark lives is the builder's to decide by the canon - not the tag message, which is immutable and would be pushed with it; e.g. the list file or a ref note in the clone - and the choice is recorded with what was rejected. Proof: a fixture where a held tag reads held, --push refuses it, and after its release --push shares it and status reads current.

Opened
: 2026-12-24

Rank
: 3
