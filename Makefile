# Checks that CI runs on every pull request. Run `make validate` to reproduce it locally.
# Needs bash, awk and xmllint (preinstalled on macOS; `apt install libxml2-utils` on Debian/Ubuntu).
# Some layout file names contain spaces, so file lists are read null-delimited.

SHELL := bash

KEYLAYOUT_DIR := mac/Workman.bundle/Contents/Resources
PLIST_DIR := mac/Workman.bundle/Contents

.PHONY: validate validate-xml validate-keycodes validate-shell

validate: validate-xml validate-keycodes validate-shell

# .keylayout files write backspace as &#x0008;, which strict XML 1.0 forbids. Apple's
# tools accept it, so swap control character references for a placeholder before parsing.
validate-xml:
	@command -v xmllint >/dev/null || { echo "error: xmllint not found (apt install libxml2-utils)"; exit 1; }
	@test -d $(KEYLAYOUT_DIR) || { echo "error: $(KEYLAYOUT_DIR) not found; run from the repo root"; exit 1; }
	@fail=0; \
	while IFS= read -r -d '' f; do \
		sed -E 's/&#x0*([0-8BCEF]|1[0-9A-Fa-f]);/\&#xFFFD;/g' "$$f" | xmllint --noout - >/dev/null 2>&1 \
			|| { echo "error: $$f is not well-formed XML"; fail=1; }; \
	done < <(find $(KEYLAYOUT_DIR) -name '*.keylayout' -print0; \
		find $(PLIST_DIR) -maxdepth 1 -name '*.plist' -print0); \
	exit $$fail

# No key code may appear twice inside one <keyMap>. Assumes one <key .../> per line,
# which is how the .keylayout files are written.
validate-keycodes:
	@fail=0; \
	while IFS= read -r -d '' f; do \
		awk '/<keyMap /{delete seen; map=$$0} \
			/<key /{match($$0, /code="[0-9]+"/); code=substr($$0, RSTART, RLENGTH); \
				if (code in seen) {print "error: " FILENAME ": duplicate " code " in " map; bad=1} \
				seen[code]=1} \
			END{exit bad}' "$$f" || fail=1; \
	done < <(find $(KEYLAYOUT_DIR) -name '*.keylayout' -print0); \
	exit $$fail

validate-shell:
	@fail=0; \
	while IFS= read -r -d '' f; do \
		bash -n "$$f" || fail=1; \
	done < <(find openbsd_console -name '*.sh' -print0); \
	exit $$fail
