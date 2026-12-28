#!/usr/bin/env bash
# Builds the site of a project with the default answers, in its own dev shell.
set -euo pipefail

just setup
just docs::build
treefmt --fail-on-change
pre-commit run --all-files

test "$(readlink glossary.md)" = docs/content/reference/glossary.md
test -s glossary.md

for page in overview getting-started reference reference/glossary project project/decisions/accepted; do
    # The sidebar only shows on pages of type "docs".
    grep -q td-sidebar "docs/public/$page/index.html"
done

# Not selected.
test ! -e docs/content/concepts
# Guidance for agents is not a page.
test -z "$(find docs/public -ipath '*claude*')"

# The render hook passes math to KaTeX, and the adr shortcode resolves an ID.
cat > docs/content/project/decisions/accepted/ADR0001-test.md <<'PAGE'
---
title: "ADR0001: Test"
id: ADR0001
url: /project/decisions/adr0001/
description: Test record.
---

See {{< adr "ADR0001" >}} and \(x^2\).
PAGE
just docs::build
adr=docs/public/project/decisions/adr0001/index.html
grep -q katex "$adr"
grep -Eq 'href="?/project/decisions/adr0001/' "$adr"

# A link to a missing record fails the build.
sed -i 's/adr "ADR0001"/adr "ADR9999"/' docs/content/project/decisions/accepted/ADR0001-test.md
if just docs::build; then
    echo "error: the build accepted a link to a missing ADR" >&2
    exit 1
fi
