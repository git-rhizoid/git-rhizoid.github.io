# Thin entry point. The data engine is tad (creation-guidelines/tad-engine), a released Rust tool;
# tables.toml declares the tables and the rules across them. The pages people read (docs/composed/) are
# written by ikb compose (grenudi/ideal-knowledge-base), one query each.
SHELL := /bin/bash
.SHELLFLAGS := -euo pipefail -c
TAD ?= tad
IKB ?= ikb

.PHONY: setup check canon sql compose land-regen verify
setup:            ## install tad and ikb from their pinned releases (checksums checked)
	./bin/install-tad.sh
	sh bin/install-ikb.sh
	$(TAD) engine
check:            ## every row and every rule across tables (tables.toml)
	$(TAD) check
canon:            ## rewrite data/ in canonical form (only when it checks out)
	$(TAD) canon
sql:              ## ask the data in SQL: make sql Q="SELECT ..." (a change is kept only if every rule holds)
	$(TAD) sql "$(Q)"
compose:          ## data/ -> docs/composed/
	$(IKB) compose
land-regen: canon compose ## what land runs after rebasing a branch onto a moved main
verify: check     ## what CI runs: data is valid and canonical, the composed pages are what their queries write
	$(IKB) compose --check
	before="$$(find data queries records -type f -print0 | sort -z | xargs -0 sha256sum)"; \
	$(TAD) canon; \
	$(TAD) fmt; \
	after="$$(find data queries records -type f -print0 | sort -z | xargs -0 sha256sum)"; \
	if [ "$$before" != "$$after" ]; then \
	  echo "data/ or a .sql file was not canonical and has been rewritten. Review and commit:"; \
	  diff <(echo "$$before") <(echo "$$after") || true; exit 1; \
	fi; echo "verify: data canonical, pages fresh"
