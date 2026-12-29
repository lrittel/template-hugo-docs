# template-hugo-docs

<!--
  Starter file from template-agents (generate_claude_md). Copier never
  overwrites it on update, so fill it in and keep it current.
-->

The agent workflow (tickets, agents, git rules) is in `.claude/rules/agent-workflow.md`, which Claude Code loads automatically. This file describes the project itself. The agents rely on it for the layout, the commands, and the code conventions.

## Layout

- `copier.yml`: the questions, and the message shown after copying.
- `template/`: the files of a generated project. Only `*.jinja` files are rendered; file names always are.
  - `template/docs/`: the site. The files in the root exist only if `dev_environment` is answered yes.
- `test/<case>/run_test.sh`: checks one generated project. `create-test-projects` in the `Justfile` generates it in `test/<case>/files/` (ignored by Git), with the answers of that case.
- `run-copier.sh`, `flake.nix`: the `nix run` wrapper, and the dev shell.

## Commands

- `just check` generates every test project and runs its checks. Run it before you consider work done.
- `just create-test-projects` only generates the test projects, to inspect them.
- Both need Nix, direnv and the network, so run them outside the Claude Code sandbox.

## Conventions

- Commit messages: Conventional Commits, with `!` for changes that existing projects have to act on.
- The template has to work with `dev_environment` answered no, on top of a project that has its own root files: `docs/` must not rely on them.
- A new question or option needs a test case that covers it.
