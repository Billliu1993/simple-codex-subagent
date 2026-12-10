simple-codex-subagent is a Claude Code plugin that hands one scoped task to the local Codex CLI through `codex exec`. `plugins/codex-subagent/` is the whole shipped plugin; `README.md` describes the rest of the layout.

## Project Basics

- Run `bash tests/run-tests.sh` before you commit a change to the plugin or the tests.
- A change under `plugins/codex-subagent/` ships only with a version bump in both `plugins/codex-subagent/.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json`. Follow "Versioning and releases" in `README.md`.

## Git and pull requests

- **Ask first** before changing `main` on the remote, whatever a skill says: pushing to it, merging a PR into it, or rewriting its history. Work freely on your own branches, including force-pushes and opening PRs.
- **Commit messages**: follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/): `<type>[optional scope]: <description>`.

## Domain

- `GLOSSARY.md` defines the domain terms. Use them in code, tests, docs, and issues.
- `docs/adr/` records the design decisions. Read the ADRs that touch the area you change.

## Documentation Style

- Write each prose paragraph or list item on a single physical line; do not hard-wrap sentences to a fixed column.
- Keep structural line breaks for headings, lists, tables, and fenced code blocks.
