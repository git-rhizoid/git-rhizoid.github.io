# Changelog

## [1.1.0](https://github.com/git-rhizoid/git-rhizoid.github.io/compare/v1.0.0...v1.1.0) (2026-12-24)


### Features

* **data:** decide the manifest format (TOML) and auth (gh, for now) ([002e22b](https://github.com/git-rhizoid/git-rhizoid.github.io/commit/002e22b116b17ccf9d02a604ef172703eef44010))
* **data:** design the boundary layer, having read argenv's real API ([ea6d4ae](https://github.com/git-rhizoid/git-rhizoid.github.io/commit/ea6d4ae245cba060e1e85a1b605596818471a2ad))
* **data:** log the boundary layer implementation and its real bugs ([ed86798](https://github.com/git-rhizoid/git-rhizoid.github.io/commit/ed867984b5730fdf772059f54b07a0bc1b9e5b1f))
* **data:** plan the v1 command surface (add/import/update/status/refresh) ([74a6b27](https://github.com/git-rhizoid/git-rhizoid.github.io/commit/74a6b270346bc8525fbcbf86d3a6f92710b86892))
* **docs:** adopt the RFC-like minimal Pages style ([03c292d](https://github.com/git-rhizoid/git-rhizoid.github.io/commit/03c292d588c33159f2fa69227419929434503f23))
* SQL is back: make sql, tad engine in setup, the recipe ([#19](https://github.com/git-rhizoid/git-rhizoid.github.io/issues/19)) ([41343f7](https://github.com/git-rhizoid/git-rhizoid.github.io/commit/41343f70330481b2ab46a849b1883535f4502989))


### Bug Fixes

* composed pages replace tad render's, and verify fails on any failed step ([#132](https://github.com/git-rhizoid/git-rhizoid.github.io/issues/132)) ([72fb665](https://github.com/git-rhizoid/git-rhizoid.github.io/commit/72fb665b649d68b7f9c3b6ca5af53229d8b6525d))

## 1.0.0 (2026-09-22)


### Features

* **data:** seed the real Rhizoid design log ([53edb26](https://github.com/git-rhizoid/git-rhizoid.github.io/commit/53edb267198c7b87ac8774d6e2a59ba16e13411b))


### Bug Fixes

* **data:** actually add the dc.py backlog item the previous commit claimed ([9f1d9d1](https://github.com/git-rhizoid/git-rhizoid.github.io/commit/9f1d9d1af4d8f3a35ab587e193533460942c75e4))

## [1.2.0](https://github.com/creation-guidelines/text-as-data-template/compare/v1.1.2...v1.2.0) (2026-09-22)


### Features

* **data:** add a backlog table as a standing example ([c6f5179](https://github.com/creation-guidelines/text-as-data-template/commit/c6f51794854b4ed2a2d992f25106108109cb531e))
* **data:** add a backlog table as a standing example ([5744f98](https://github.com/creation-guidelines/text-as-data-template/commit/5744f985f43b81c70ec0834130a2d8e9834e74ea))
* **data:** add session_log, and tad-engine's real backlog ([38fcf4c](https://github.com/creation-guidelines/text-as-data-template/commit/38fcf4c91d3f39016464343ecd72fa9c4562f734))
* **data:** add session_log, and tad-engine's real backlog ([575ebfb](https://github.com/creation-guidelines/text-as-data-template/commit/575ebfb6a69dfa0ab584cabe6343c7c9369f07d5))

## [1.1.2](https://github.com/creation-guidelines/text-as-data-template/compare/v1.1.1...v1.1.2) (2026-09-22)


### Bug Fixes

* **ci:** always pass -m to git subrepo, drop commitlint exemption ([48ebe4e](https://github.com/creation-guidelines/text-as-data-template/commit/48ebe4e99206156ae5169a1780f503886b46281f))
* **ci:** always pass -m to git subrepo, drop the ignores exemption ([e06a0c3](https://github.com/creation-guidelines/text-as-data-template/commit/e06a0c37315ddf09bde394e1f51fa0f9d4c971c2))

## [1.1.1](https://github.com/creation-guidelines/text-as-data-template/compare/v1.1.0...v1.1.1) (2026-09-22)


### Bug Fixes

* **ci:** ignore git subtree's auto-generated commit messages in commitlint ([6c35ad1](https://github.com/creation-guidelines/text-as-data-template/commit/6c35ad13be329a2c8271a7f1c24f95cec7a50609))

## [1.1.0](https://github.com/creation-guidelines/text-as-data-template/compare/v1.0.0...v1.1.0) (2026-09-21)


### Features

* **data:** add a third example concept ([#6](https://github.com/creation-guidelines/text-as-data-template/issues/6)) ([ecb7e80](https://github.com/creation-guidelines/text-as-data-template/commit/ecb7e80cd9677ccf0dd989930b8c26acb83f24b9))

## 1.0.0 (2026-09-21)


### Features

* initial text-as-data template ([a7e7ace](https://github.com/creation-guidelines/text-as-data-template/commit/a7e7ace5372e4d5379d093d72e07aaedd583ef20))


### Bug Fixes

* **ci:** relax commitlint rules that reject Dependabot's own commit format ([7ffb7fb](https://github.com/creation-guidelines/text-as-data-template/commit/7ffb7fb4e45d5b7c81b6ad731fc88f5c01ff9981))
