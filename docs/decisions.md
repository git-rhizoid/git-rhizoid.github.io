<!-- Generated from data/ by tad. Do not edit by hand. -->

# Decisions

<a id="2026-11-23-standard-tools-drive-cut-or-write"></a>
### 2026-11-23-standard-tools-drive-cut-or-write

Date
: 2026-11-23

Brief
: git worktree and git rerere: drive the git CLI; b4: drive the git and kernel tools it wraps, not b4 - rhizoid's code is only what no tool has.

Decision
: git worktree: drive the git CLI (git worktree add --detach, lock --reason, remove), behind rhizoid's GitPort. git rerere: drive the git CLI - assemble is git merge with rerere.enabled and rerere.autoUpdate, stopping when a conflict is left. b4: none of the three as b4 - drive the git and kernel-tree tools it wraps: git format-patch --cover-letter -vN --base to cut a series, git range-diff, the kernel's get_maintainer.pl for recipients, checkpatch.pl for checks; collecting trailers from lore and sending stay out of rhizoid (the author sends), and the branch shape stays b4-compatible so the author may use b4 himself. Rhizome stays the direction, not a dependency: nothing here waits on it. The rule under all three: rhizoid's own code is the part no tool has - the list, the order, the tags, the refusal to edit an int/ branch by hand, the reproduction check, the output for records; git's own work is git's. A cutting (rhizcut) with wrapping code becomes the road when a needed library lacks one small thing and its upstream wants it - the first candidate: gix worktree add/lock, offered upstream. Kept open: gix's in-memory merge_commits as a dry run naming the two conflicting topics before touching a worktree, a later item only if it pays.

Why
: The author's words of 2026-11-23: "we dont want to reinvent a where where its not needed, unless it gives better quality, simplicity, elegancy, and we could weigh the possibility of using them as rhizcuts instead of driving them through cli's". So each tool was weighed three ways: drive the CLI, take it as a rhizcut used as a library, or write our own. Coverage checked 2026-11-23 against gix 0.85.0, git2 0.21.0 / libgit2 1.9.7 and git 2.56.1 (upstream roadmaps not checked, not known yet) (sources gitoxide, git2-rs, git-rerere): list worktrees - git yes, gix yes (worktrees(), proxies), libgit2 yes; add/lock/unlock worktree - git yes, gix no (read only), libgit2 yes (WorktreeAddOptions::lock, lock, unlock, prune); merge commits/trees - git yes, gix yes in memory (merge_commits, merge_trees), libgit2 yes; rerere (.git/rr-cache) - git yes, gix no, libgit2 no; rebase onto another base - git yes, gix no, libgit2 basic without rerere; format-patch with cover letter and --base - git yes, gix no, libgit2 one patch at a time (git_email_create), no cover letter, no --base; range-diff - git yes, gix no, libgit2 no. rhizoid already drives the git CLI behind GitPort (crates/rhizoid-cli/src/git_repos.rs, rhizoid main 0ffb48a). Worktree: git2 could do it, but would add libgit2 - C, a second git implementation whose worktree files must agree with the CLI's that people and prune use - for three calls; gix cannot add or lock today. Rerere: its point is one memory shared by every hand on the one kernel clone - the builder's git, the author's git, rhizoid; only git's own rerere reads and writes that rr-cache, and a second implementation must hash conflicts exactly as git does or it silently misses, or replays a wrong resolution; neither gix nor libgit2 has it. b4: what we need of it is git's or the kernel tree's own tools; b4 is Python (practice 21).

Rejected
: git worktree: a gix cutting adding worktree add/lock (worth offering upstream as a pull request, not carrying); our own (it would rewrite .git/worktrees/ by hand); git2/libgit2 as a library (a second C git implementation for three calls). git rerere: a gix cutting with a gix-rerere crate (a large exact-compatibility port, with no upstream to stay in step with); our own (the same, worse). b4: driving b4 (Python, practice 21; already rejected as a requirement in linux-phone-oco/docs decision 2026-11-23-structure-kernel-topics-and-integration); a b4 cutting as a library (Python cannot be a Rust library); a Rust rewrite of b4 (reinvention without gain: the parts we need are git's).

About
: rhizoid's kernel flows for linux-phone-oco: assembling test kernels from topic branches, topic and fork status, cutting series versions for upstream


<a id="2026-11-23-rhizoid-carries-the-structure-git-flows"></a>
### 2026-11-23-rhizoid-carries-the-structure-git-flows

Date
: 2026-11-23

Brief
: rhizoid carries the git work of linux-phone-oco's structure, generic: assemble, status over kernel edges, send-back, fork to upstream in its graph file.

Decision
: rhizoid carries the git work of linux-phone-oco's structure, generic (no tad, no phones): assemble (list -> int/ tag), status over topic, backport, int and fork edges, send-back (series version; never signs, sends or pushes), fork -> upstream in its graph file. It owns the list format; each lab owns its file. Callers keep their record checks (lab-tools: upstream-item row, FROMLIST). Worktrees at ${AGENT_WORKTREES:-~/.local/share/agent-worktrees}/REPO/rhizoid/NAME, held with git worktree lock, never elsewhere.

Why
: The author asked (2026-11-23) that the git flows run on rhizoid; rhizoid's cutting, tracking-vs-patch and clean-patch-back are that layout; the roles' answers in the rhizoid lane's needs draft (walleye, surya, upstreams, ideal-agent, orchestration); linux-phone-oco/docs decision 2026-11-23-structure-git-flows-run-on-rhizoid.

Rejected
: The merge loop in lab-tools (a second git tool); rhizoid reading tad records (it stays generic and prints what a record command takes); forks in lab.toml [clones] (two places, one fact); worktrees via agent-env's branch (a shell function, not callable from a program); lab-only dts laid in by rhizoid (the tree must equal its tag; the build script keeps them).

About
: linux-phone-oco's git flows: kernel topics, integration and sending upstream


<a id="2026-11-23-structure-flows-ranked-first"></a>
### 2026-11-23-structure-flows-ranked-first

Date
: 2026-11-23

Brief
: The backlog order becomes assemble, status over kernel edges, send-back, pins in one place, then follow, slice-consumption, rhizcut, cutting-as-cargo-dependency.

Decision
: The order becomes: assemble (assemble-from-list), status over kernel edges (status-over-kernel-edges), send-back (send-back-writes-the-upstream-item), pins in one place (followers-one-pin-bump), then follow-by-conformance, slice-consumption, rhizcut, cutting-as-cargo-dependency - the backlog's rank 2 to 9.

Why
: Phone lanes wait on assemble and status; the author (2026-11-23): when walleye resumes "depends on what quality we can acheive with git-rhizoid". send-back's need is now concrete (the upstreams lane's answer). Rests on decision 2026-11-23-rhizoid-carries-the-structure-git-flows and linux-phone-oco/docs decision 2026-11-23-structure-git-flows-run-on-rhizoid.

Rejected
: Keeping the unpark order of 2026-11-18 (status, follow, send-back, cuttings): follow serves idealkb's slices, which have a working shell today; the kernel flows have no tool.

About
: the backlog's rank

Supersedes
: the order of session_log 2026-11-18-unparked-by-the-authors-yes


<a id="2026-11-23-rhizoid-stays-general"></a>
### 2026-11-23-rhizoid-stays-general

Date
: 2026-11-23

Brief
: rhizoid holds no default path, names, tag pattern or branch scheme of any one project in code: list files and graphs name them; the kernel layout is an example.

Decision
: No default path, names, tag pattern or branch scheme of any one project in code. assemble's list file is a required argument (--lists, or RHIZOID_LISTS); it names its own optional name (device is read as name, for files labs already wrote), its tag template (tag = "int/{name}/{list}/{base}/{n}" only as the default) and the branch patterns its lists may name (none: any branch). status reads an [[integration]] edge whose scheme, topics and the shape of assembled tags are the graph's data. ABOUT and the README say what rhizoid is for any repository; linux-phone-oco's kernel layout is an example in examples/ (kernel-topics.toml, kernel.graph.toml).

Why
: The author asked (2026-11-23, relayed by the rhizoid lane coordinator): "rhizoid is a general tool, not bound to only kernel ?" - it is, and must stay so. The Top Coordinator found three places in v0.1.1 that assumed kernels or devices: the default list path kernel/topics.toml, ABOUT's "assemble test kernels", and the hard-wired int/{device}/{list}/{base}/ tag with a device field.

Rejected
: Kernel defaults kept for convenience (they bind the tool to one user); a built-in kernel profile or subcommand (the same, hidden); a required device field (a name is optional, and only a tag template may use it).

About
: rhizoid assemble and rhizoid status


<a id="2026-11-23-pins-stay-with-their-readers"></a>
### 2026-11-23-pins-stay-with-their-readers

Date
: 2026-11-23

Brief
: Each pin stays in the file its reader reads (idealkb.toml for follow, lab.toml for lpoco-host, Cargo.toml for cargo); rhizoid bump lists them in one place rather than one file holding them all.

Decision
: No follower-wide pin file. A pin stays where the tool that uses it reads it: a slice's in its pin file (idealkb.toml, devicebase.toml), which follow reads and moves; a tool's in its key or line (lab.toml's tools.lpoco, a Cargo git tag), which its installer or cargo reads. The one place is rhizoid bump: every pin of the graph listed together, read where it lives, and moved there. The author's go, 2026-11-23: "ok, it sounds reasonable, if it does not introduce drift and busy work, then ok". His condition is the decision's test: rhizoid bump stays the only thing that moves pins - no second copy of any pin, no hand edit anyone must keep in sync. If building it shows drift or extra work, it goes back to the author through the top coordinator, never a workaround.

Why
: slice-consumption asked for one pin file the follower owns, for every kind. By the time it was built every kind had a reader that reads its own file - follow.sh and rhizoid follow, lpoco-host, cargo - and none of them reads a second file; a follower-wide file would hold each version twice, and the two would drift. rhizoid bump already gives what the one file was for: every pin seen together, and moved by one command.

Rejected
: A follower-wide pin file read by rhizoid (two places, one fact: the reader's file and rhizoid's would drift); a pin file that the readers are changed to read (it would bind lpoco-host and cargo and idealkb to rhizoid's format, for no gain over listing).

About
: slice-consumption, followers-one-pin-bump


<a id="2026-11-23-cuttings-live-in-the-graph"></a>
### 2026-11-23-cuttings-live-in-the-graph

Date
: 2026-11-23

Brief
: A cutting is recorded in the repository graph, as its [[fork]] edge with patches and added; rhizoid.toml, its manifest and init are retired.

Decision
: The repository graph is the one record of a cutting: its [[fork]] edge (fork, upstream, tracking branch, upstream branch) also says patches - one branch, rhizoid/patch unless named, or integration, the topics the repository's [[integration]] edge assembles - and added (add or import); the graph may name fork_org, where add forks to. rhizoid.toml, its [[module]] manifest and rhizoid init are retired; graphs of v0.2.x read unchanged, their [[fork]] edges forks and not yet cuttings. .rhizoid/module.toml stays on a one-branch cutting's patch branch, the fork's own record; an integration cutting has none.

Why
: The rhizoid lane coordinator (2026-11-23), reading rhizcut's design: the graph already says fork -> upstream ([[fork]] edges; linux-phone-oco/docs decision 2026-11-23-structure-git-flows-run-on-rhizoid; docs' rhizoid.graph.toml), so a rhizoid.toml [[module]] list would say the same fact twice. And the first real cuttings (linux-phone-oco/linux, sxmo-utils) keep their changes as topic branches assembled by an [[integration]] edge, never on one patch branch.

Rejected
: Two files, rhizoid.toml beside the graph (one fact in two places, which drift); one patch branch for every cutting (a kernel's changes are topics, assembled by the integration edge); a .rhizoid/module.toml required in every fork (an integration cutting pushes nothing to its fork).

About
: rhizcut

Supersedes
: concepts manifest-file-format and fork-destination-manifest, for where a cutting is recorded


<a id="2026-11-23-every-pin-one-pushed-mover"></a>
### 2026-11-23-every-pin-one-pushed-mover

Date
: 2026-11-23

Brief
: Every pin has exactly one mover, named on its edge, and every mover pushes (a timer that lands through the follower's checks); the graph covers a pin table whole; declared own files read as declared.

Decision
: (1) One mover per pin, named on its edge: moved_by on [[tool]] and [[slice]] (the slices: idealkb-update-pins; tad: tad-update-pins; lab.toml tools.lpoco: lpoco-host-follow; default: rhizoid-bump). bump now moves only the edges whose mover is rhizoid-bump, and lists the rest with their mover. This amends 2026-11-23-pins-stay-with-their-readers: the one place to see every pin is still bump, but the one mover of a pin is the job its edge names, never two. (2) bump pushes too, the same way the other three do: bump now --land runs the graph's [bump] land argv (here ["land"]) on each bumped branch, so a bump lands when the follower's checks pass, and a failed gate or check leaves the one PR a person sees. rhizoid ships a user service and timer (packaging/systemd, hourly, rhizoid bump now --fetch --land on the graph) on idealkb-update-pins' pattern. Orchestration enables it on the lab host. (3) The graph covers a pin table whole: [[pins]] names a follower's file and table (lab.toml [tools]; a Cargo.toml's git dependencies), and status's pin-coverage check calls a key in it that no edge covers and no unpinned entry (with its why) excuses moved-by-hand, naming the key. A new pin is then a finding at the next status, which patrol runs each round. (4) status reads a slice follower's own and [why] as declared (idealkb decision 2026-11-23-own-files-read-as-declared): a file with a reason is current, with a note when the release changed it, and only an unlisted differing file is moved by hand. (5) One pin, one place: status's pin-copies check searches each follower's tracked files (git grep) for the pin's tag name as bump writes it (tag_prefix, version, tag_suffix) outside the pin file and its also files, and calls each copy moved-by-hand with its file and line; bump now refuses a pin that has a copy (pin.N.state=refused, naming the copies), so a bump never moves one copy of three. A place that must show the version reads the pin; it does not repeat it. (6) A tag means a change: a source in the graph releases a module only when that module changed, so no follower gets a bump that carries nothing. This is the source's rule, kept at the source (lab-tools' lockstep releases are fixed on lab-tools' queue), not filtered by rhizoid. The test is the author's condition: no person runs bump, status shows no standing line for anything declared, and a pin is behind for no longer than one period of its mover. (7) A standing finding is not a failed run (the rhizoid lane coordinator, 2026-11-23, once the hourly unit went red every hour for the two lpoco-attended pins refused for their copies): bump now ends 0 when the only pins it could not move are refused for a standing reason status already reports as drift (pin-copies; a coverage finding later), still listing them (pin.N.state=refused, pin.N.why) - status and patrol carry that drift; it ends 1 when the run itself failed at something (a gate that said no, a land, push or pull request that failed, a git or read error), 2 when it could not run. Released in rhizoid v0.3.8. (8) A failed gate is a draft a person sees (the rhizoid lane coordinator, 2026-11-23, after the first unattended bump: lpoco-manifest 0.44.4 to 0.44.5 in lab-tools' attended/Cargo.toml gated-out by cargo test, exit 101, seen only as a red unit in the lab's journal): under bump now --pr or --land a gated-out pin is committed on its branch, pushed and opened as a draft pull request carrying the gate's argv, exit and the tail of its output, never landed; a later run says branch-exists and opens nothing; a newer release's pull request closes the earlier ones of the same pin with a comment naming it. Released in rhizoid v0.3.10.

Why
: The author, 2026-11-23, accepted pins-stay-with-their-readers on his condition 'if it does not introduce drift and busy work, then ok' and then asked why it was not met. Each gap got a fix after the fact: the tools.rhizoid edge, patrol watching behind pins, the idealkb noise. Research 2026-11-23-why-pins-drift-research: three of four pin kinds already push by timer, the fourth, rhizoid bump, is pull; nothing compares pin files with the graph; status reads declared intent as drift. Renovate, Dependabot and update-flake-lock make behind a passing state by schedule plus landing on green. Orchestration's bump round, 2026-11-23, relayed by the top coordinator: google-walleye-lab #790 had the attended pin also in the procedures' headers and CI, so bump moved one copy and 0.41.0 and the new version were both linked (docs item attended-pin-is-one-pin); and lab-tools releases every crate in lockstep, so each release bumps lpoco-attended in both labs when attended did not change.

Rejected
: bump as the one mover everywhere: lpoco-host-follow must install before it lands the pin (the pin is the record of what runs), and idealkb-update-pins also lays files; replacing two working conveyors is churn. A release hook in each source's CI: a token into every follower from every source and config per source, while the lab already runs three timers. Renovate with regex managers or Dependabot: a new tool and service for what bump already does; Dependabot cannot read our pin files. GitHub auto-merge on bump PRs: our changes land through land (practice 7). Generating edges by scanning pin files, as Renovate's managers do: a key cannot say its source or tag scheme (tools.land and agent-env pin git revs, oco-work is unknown); a coverage check with declared exceptions covers a new pin without guessing. A suppress list inside rhizoid: a second place for what idealkb.toml already says. For one place: bump replacing every copy (it would edit files no edge names, and the copies would stay). For a tag that carries nothing: rhizoid skipping releases whose module did not change (a filter at every follower for what the source stops once).

About
: pins, bump, status

Research
: 2026-11-23-why-pins-drift-research


<a id="2026-11-23-reference-edge"></a>
### 2026-11-23-reference-edge

Date
: 2026-11-23

Brief
: A [[reference]] edge names a source read beside the work: a fixed tag in the work's clone, checked by status, never merged, pushed, bumped or sent back.

Decision
: [[reference]] in the graph: repo (the clone it lives in, by the graph's [clones] key), name, url, ref (the upstream tag or branch at the build), commit (the exact sha: the check), tag (the local tag, e.g. reference/android-walleye/BUILD) and why. status's reference check: the tag exists and peels to commit is current; missing is behind, printing the fetch that makes it; any other commit is moved-by-hand. status --fetch fetches ref from url into the tag only when the tag is missing (depth when the edge gives one), and never moves an existing tag. A reference is no pin and no fork: bump, update and send-back never read it, and assemble refuses a list whose base or entry is a reference tag; name-scheme accepts the reference tags it names. Generic: any repository, any source (a vendor kernel, busybox, an AOSP piece).

Why
: The Top relayed the need with the author's agreement, 2026-11-23: read the working system's source before fixing; walleye's Android kernel at the phone's exact build, then surya's vendor kernel. Research 2026-11-23-reference-edge-research: a tag in the same clone gives a fixed named tree that shares objects with the port and is in every worktree, as porters keep a downstream tree beside the port and repo manifests pin each repository by revision.

Rejected
: Alternates or clone --reference: borrows objects only, no named tree, and the clone breaks when the borrowed repository is pruned. A submodule: puts the reference inside the tree, where it is built and merged. A separate clone per reference: gigabytes again, and no diff or log -S across the two trees. A repo manifest: a new tool for one entry per clone. A remote-tracking branch: moves on every fetch, not fixed at the build. A [[fork]] edge: forks are tracked, updated and pushed. Web pages: read rarely, as today.

About
: graph, status, reference

Research
: 2026-11-23-reference-edge-research


<a id="2026-12-03-rust-ide-one-in-rhizoid"></a>
### 2026-12-03-rust-ide-one-in-rhizoid

Date
: 2026-12-03

Brief
: rhizoid's sessions get the rust-ide-one plugin through rhizoid's own .claude/settings.json: one rust-analyzer bridge per worktree being worked in.

Decision
: rhizoid carries .claude/settings.json naming the marketplace grenudi/rust-ide-one and enabling rust-ide-one@rust-ide-one, its text taken byte for byte from rust-ide-one main's own .claude/settings.json. The author's words, 2026-12-03: asked whether to enable it only in Rust repositories or for every session, "do what best fits our ways" (the Top chose Rust repositories only, each through its own project settings); on the bridges' memory, "about bridges we'll see on practise"; and in the rhizoid coordinator's session, "yes" to committing it here. The bridge needs the composition installed on the machine (nix run github:grenudi/rust-ide-one#install, a user build); it is on the lab.

Why
: rhizoid is a Rust workspace, and a session changing it gains rename, references and diagnostics from rust-analyzer instead of text search. A project's own settings scope the plugin to the repositories it fits, as the design's one bridge per worktree says.

Rejected
: Enabling it for every session in the user's settings: most sessions work in no Rust repository and would pay about 1.6 GB per bridge for nothing. A memory cap now: the author chose to see on practice first.

About
: rust-ide-one


<a id="2026-12-03-ci-pins-idealkb"></a>
### 2026-12-03-ci-pins-idealkb

Date
: 2026-12-03

Brief
: rhizoid's CI runs the follow conformance test against a pinned idealkb release, moved by rhizoid-bump, not against idealkb main.

Decision
: The CI step 'Follow agrees with idealkb's follow.sh' clones grenudi/ideal-knowledge-base at a release tag (git clone --depth 1 --branch v{version}), starting at v0.32.0, the first release with a base in a folder (#121, #123). The pin is one line in .github/workflows/ci.yml, declared as a [[tool]] edge in docs' rhizoid.graph.toml (source grenudi/ideal-knowledge-base, tag_prefix v, pin .github/workflows/ci.yml, line with {version}, follower git-rhizoid/rhizoid), moved by the hourly rhizoid-bump timer with --land. A new idealkb release then arrives as its own bump pull request whose CI is the conformance gate; a failure stays a draft PR for the builder, as decision 2026-11-23-every-pin-one-pushed-mover says.

Why
: Seen 2026-12-03: idealkb #121/#123 added a test-follow case, and every rhizoid PR failed CI, including #60, which changed only a settings file. An unpinned dependency moves under every change; a pinned one moves in one place, where its failure is read for what it is. The pin with a mover keeps rhizoid at most one hour behind, with no hand.

Rejected
: Testing against idealkb main: any idealkb change breaks unrelated rhizoid changes (what happened). A pin with no mover: rhizoid falls behind idealkb with nothing saying so, the drift the pins decision exists to prevent. A scheduled run against main beside the pinned one: a second signal and a second thing to watch, where the bump PR already is the signal.

About
: follow


<a id="2026-12-08-a-dated-release-is-its-numbers"></a>
### 2026-12-08-a-dated-release-is-its-numbers

Date
: 2026-12-08

Brief
: A release named by its date (2026-12-07) is read as the numbers 2026, 12, 7: cut tags, status and bump order it with no field on the edge.

Decision
: rhizoid reads a release as whole numbers with one separator through it: dots (0.43.0), or dashes for a release named by its date (2026-12-07). One reading (text::release_parts) serves release_number and cut_order, so a cutting's CutTag step names its cut 2026-12-07-cut.1, and status and bump order cuts by release, then N, as before. A mix of separators (1.1-rc1) is no release, as a release candidate was not before. A source whose releases carry no prefix is a cutting with cut_tags = "" and a [[tool]] with tag_prefix = "" and tag_suffix = "-cut.N".

Why
: The backlog row cuttings-take-dated-release-tags asked for an edge to name how its releases order. Looking at the tags, a release's own text already says it: a YYYY-MM-DD date compares correctly as three numbers once read with - as the separator, and no dotted release has a dash between its numbers. A field would be one more thing to set right on every edge for no case it decides that the text does not.

Rejected
: A field on the [[fork]] and [[tool]] edges naming the separator or a tag pattern (the row's first idea): nothing it would decide that the release's text does not, and a second place to get wrong. Parsing dates as dates (chrono): a dependency for an order plain numbers already give. Accepting either separator anywhere in one release: 1.1-2 would read as a release, and 1.1-rc1's rc would hang on whether 'rc1' parses.

About
: cuttings


<a id="2026-12-08-a-consumer-builds-against-a-worktree-by-a-local-patch"></a>
### 2026-12-08-a-consumer-builds-against-a-worktree-by-a-local-patch

Date
: 2026-12-08

Brief
: A consumer builds against a cutting's worktree through a Cargo [patch] in its own uncommitted .cargo/config.toml, written by rhizoid use-worktree and taken out by rhizoid use-tag; status says patched-to-worktree and bump moves nothing meanwhile.

Decision
: rhizoid use-worktree MODULE DIR [--repo DIR] reads, from the pin files of the graph's [[tool]] edges whose source is MODULE, the packages the consumer takes from MODULE by git; asks cargo metadata --no-deps where each is in DIR; and writes one marked part, [patch."URL"] with each package { path = ... }, to the checkout's .cargo/config.toml (Cargo reads [patch] from config since 1.56, source cargo-patch-in-config). The file is kept out of commits: ignored already, or named in the clone's info/exclude; a checkout that tracks its .cargo/config.toml is refused. rhizoid use-tag MODULE takes out only that part (the file goes when nothing else is in it). status reads the .cargo/config.toml of every checkout of a follower (its clone and the clone's worktrees): any [patch] of a tool's source, rhizoid's or written by hand, makes that tool pin patched-to-worktree, a verdict of its own that is drift and never current. bump now refuses such a pin as a standing reason, as it does pin-copies. Building against the patch rewrites Cargo.lock, which is why nothing lands while it is in place.

Why
: The consumer needs a live edit loop on the cutting before a cut tag exists; Cargo's own override needs no change to the committed manifest, so the pin stays what bump moves. Reading the config as TOML in status catches an override however it was written; refusing a tracked config keeps the promise that the override is never committed.

Rejected
: Verb names: patch and unpatch (rhizoid's patches already means a cutting's patch branch), override (Cargo's word for a different thing, path overrides in paths = [...]), assemble --done style flags on one verb (two acts, two verbs read plainer). A path dependency written into Cargo.toml itself: it would be committed and move the pin bump owns. [paths] overrides in config: Cargo deprecates them for anything but same-version fixes and they warn. Writing to a tracked config with git update-index --skip-worktree: a hidden local state that a pull or a stash undoes. Leaving bump free while an override is in place: a bump would land a pin the consumer was not building against.

About
: cuttings


<a id="2026-12-13-a-tool-edge-names-the-key-of-the-commit-under-its-tag"></a>
### 2026-12-13-a-tool-edge-names-the-key-of-the-commit-under-its-tag

Date
: 2026-12-13

Brief
: A [[tool]] edge may name rev_key beside key: a second key of the pin file holding the commit the newest tag peels to, read by status and bump and moved with the version in one commit.

Decision
: [[tool]] gains rev_key (a dotted key, as key is), valid only with key and never the same key. The newest release's tag is peeled with git rev-parse refs/tags/TAG^{commit} in the source's clone (Repos::tag_commit), so an annotated tag gives its commit, not the tag object. status and bump read both values; a pin is current only when the version is the newest release and the rev is exactly that commit, else behind (the status detail names both revs; bump lists pinned_rev and latest_rev). bump now edits the version as before, then the rev by the same one-quoted-value, read-back-alone rule, in one commit on rhizoid/bump/NAME-VERSION; a version current with its rev behind moves the rev alone on NAME-VERSION-rev with its own title; a file naming no rev is refused naming the key. pin-copies is unchanged: it looks for the tag name, which a commit hash never is. Released as v0.4.0 (rhizoid #93). lab-machine's land edge: key tools.land.version, rev_key tools.land.rev, tag_prefix v, source grenudi/ideal-agent; docs' pins entry must drop land from unpinned.

Why
: The canon's kiss and one way: the edge already reads a pin by key; the second key is the same reading again, reusing the quoted-value edit and its read-back, with no new template syntax. Case: lab-machine lab.toml [tools.land] rev and version of grenudi/ideal-agent v0.3.123 (backlog edge-writes-tag-commit).

Rejected
: A {commit} placeholder in value or line: a line or value is one place, and lab.toml holds rev and version as two keys, so one template cannot reach both; it would also need a second edit path. A gate script that writes rev: bends around the gap, leaves the pin half-read by status. Comparing the tag object: an annotated tag's object is not the commit pinned.


<a id="2026-12-23-a-tool-edge-declares-the-other-lines-that-name-its-release"></a>
### 2026-12-23-a-tool-edge-declares-the-other-lines-that-name-its-release

Date
: 2026-12-23

Brief
: A [[tool]] edge may declare copies = [{ file = GLOB, line = TEMPLATE with {version} }]: the other lines of a follower that name its release, read by status and moved with the pin by bump in one commit.

Decision
: [[tool]] gains copies. file is a git glob that git itself reads at the graph revision (diff-tree from the empty tree with :(top,glob)); line is the whole line with one {version}, naming one word. Each file the glob matches holds a line of that shape and every such line is moved; it is never the pin file or one of also; a file marked rhizoid-records is passed over. status calls the pin behind when any line differs from the newest release; bump now writes the pin and the copies in one commit (NAME-VERSION-copies when only copies were behind) and, with the commit current, leaves rev_key alone. A matched file without the line, or a glob matching no file, is behind and refused by name. pin-copies excludes exactly the declared lines, and now looks for the pinned tag and every older tag a declared line still names. Released as rhizoid v0.5.0 (rhizoid #97). Hosts move to it before a graph uses copies, since graph types deny unknown fields.

Why
: The canon's one fact one owner: where a copy must exist it names its mover (dry). The schema practice puts the producer's tag on every data file's #:schema line, so those copies must exist; declaring them by glob and line keeps the refusal for every other mention. Case: surya-lab parts and osfact (backlog edge-moves-schema-copies).

Rejected
: One [[tool]] edge per file: each counts the others as copies, and a new part needs a new edge. Excluding whole declared files from pin-copies: a second mention in them would be left stale unseen. Moving any mention of the tag found anywhere: history and prose would be rewritten. A {version} template without a glob, one entry per file: the graph would follow every file a follower adds. A glob matcher of our own or a new crate: git already reads globs.


<a id="2026-12-24-rhizoid-is-the-one-follow"></a>
### 2026-12-24-rhizoid-is-the-one-follow

Date
: 2026-12-24

Brief
: rhizoid follow is the one implementation of following an idealkb-style slice; idealkb's bin/follow.sh goes, update-pins.sh calls a pinned rhizoid, and the slice format is specified in rhizoid.

Decision
: Asked by ideal-knowledge-base's owner, 2026-12-24, after three rounds of escapes closed in both tools. (1) rhizoid v0.6.2 does what update-pins.sh needs of follow.sh: same stdout, exit codes 0/3/2/1 and files; the two lines it parses are printed character for character; idealkb v0.46.6's test-follow.sh passes with rhizoid standing in. rhizoid stays stricter where it refuses an escape follow.sh lets through. (2) idealkb pins a rhizoid release and the sha256 of its x86_64 Linux binary in its own files, downloads the release asset, refuses it unless its sha256 is the pinned one (the asset's .sha256 alone is not trust, it comes from the same place), and installs it to a path of its own, e.g. ${XDG_CACHE_HOME:-$HOME/.cache}/idealkb/rhizoid-vX/rhizoid; the pin and its sha move together through rhizoid bump once edge-moves-checksums is done. Elsewhere, cargo install --locked --git https://github.com/git-rhizoid/rhizoid --tag vX --root PATH. (3) rhizoid keeps the specification of the slice format (generic, #! remove/pin/marker/from, own, the marked part, the base in a folder, install scripts at the root, exit codes, said lines) as a document beside its tests, general and not idealkb's; idealkb owns what its slice holds (which files, its markers) and keeps an acceptance test running its scratch bases against the pinned rhizoid. follow_agrees in rhizoid compares against follow.sh only while follow.sh exists, then rhizoid's own tests are the conformance.

Why
: Each escape had to be closed twice, and a shell check only closes the shape found; rhizoid has the place checks, tests of every escape and a conformance suite. One implementation, one specification, one set of tests.

Rejected
: Keeping both with follow_agrees forever (every hole twice); rhizoid's spec held in idealkb (the one implementation would conform to a document it does not own); rhizoid defaulting --source to its own clone (rhizoid has no clone of the source; the caller names it); installing into ~/.local/bin (shared, unpinned).


<a id="2026-12-24-a-tool-edge-moves-its-sha256"></a>
### 2026-12-24-a-tool-edge-moves-its-sha256

Date
: 2026-12-24

Brief
: A [[tool]] edge names its pinned sums as sha256 = [{key|line, asset|path}]; bump moves them with the version, from GitHub's asset digest or the file at the tag, and never writes over a wrong one at the newest version.

Decision
: Built in rhizoid v0.7.0 (PR #123). Each entry says where the pin file holds the sum (key, or a whole line with one {sha256}) and what it is of: a release asset (the digest GitHub computed of the stored bytes, asked with gh api) or a file of the source at the tag, hashed from the clone. bump moves version and sums in one commit; the bump PR checks and review are the gate. status (pin-sha256) calls a sum that is not the pinned release's, unnamed or on two lines moved-by-hand, and one not checked or not yet given by the newest release behind. bump refuses, as a standing reason, a release that gives no sum and a wrong sum at the newest version; a gh or path error is that pin's alone.

Why
: surya pins five sums beside osfact and idealkb a rhizoid binary's; without them a sha-pinned tool cannot ride the timer. The digest is the hash of the bytes a consumer downloads, needs no download, and does not rest on a sum file the uploader wrote. A file replaced under a tag must never be laundered into a pin.

Rejected
: Reading the release's ASSET.sha256 (written by the same uploader as the asset, and not every project publishes one); downloading and hashing each asset on every status run (the same trust as the digest, at megabytes per edge per run); asset sums only (surya pins four files of the source too); overwriting a wrong sum at the current version (launders a replaced asset); a gh failure stopping the whole run (one edge's outage would stop every pin).
