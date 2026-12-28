# Hugo Docs Template

A [Copier](https://copier.readthedocs.io) template for a documentation site in `docs/`, built with [Hugo](https://gohugo.io) and the [Docsy](https://www.docsy.dev) theme.

## Usage

```bash
# Without Nix
copier copy --trust "https://github.com/lrittel/template-hugo-docs.git" <destination>

# With Nix
nix run "github:lrittel/template-hugo-docs" -- copy --trust <destination>
```

To update a project later, name its answers file:

```bash
copier update --trust --answers-file .copier-answers.docs.yml
```

## What you get

- `docs/`: the site, with KaTeX math, Mermaid diagrams, dark mode, a `Justfile`, and a `CLAUDE.md`.
- `.github/workflows/check-docs.yaml`: builds the site and checks its formatting, in the `docs` dev shell.
- `sections`: one folder per selected top-level section.
  - `reference` adds a glossary, with a symlink to it in the repository root.
  - `project` adds architecture decision records and the `adr` shortcode, which fails the build on a broken link.
- `dev_environment`: `flake.nix`, `Justfile`, `.envrc`, `.gitignore`, `.gitlint`, `.pre-commit-config.yaml`, `.mdformat.toml`, and `README.md` in the root. The hooks check the files and enforce conventional commits. Answer no for a repository that has its own. It then needs `mod docs` in its `Justfile`, and a `docs` dev shell with `just`, `treefmt`, `hugo`, `go`, `nodejs_24`, and `dart-sass`.

## Development

`just run-tests` creates the projects in `test/` and builds their sites.
