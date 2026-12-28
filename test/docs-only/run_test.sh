#!/usr/bin/env bash
# Builds the site of a project without the root files, in the dev shell of the template.
set -euo pipefail

for file in flake.nix flake.lock Justfile .envrc .gitignore .gitlint .pre-commit-config.yaml .mdformat.toml README.md glossary.md; do
    test ! -e "$file"
done
test ! -e docs/content/project
test ! -e docs/layouts/shortcodes/adr.html

just --justfile docs/Justfile setup
just --justfile docs/Justfile build

for page in concepts changelog; do
    grep -q td-sidebar "docs/public/$page/index.html"
done
