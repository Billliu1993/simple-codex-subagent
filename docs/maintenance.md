# Maintaining the agent setup

The maintainer's coding-agent setup is the skills from [mattpocock/skills](https://github.com/mattpocock/skills), the pstack plugin, and two gitignored files: `CLAUDE.local.md` and `.claude/settings.local.json`. Contributors don't need any of it.

The skills live in the gitignored `.claude/skills/`, next to the tracked `check-codex-updates` skill. [skills-lock.json](../skills-lock.json) pins each skill to an upstream commit. The skills CLI needs Node.js 22.20 or later.

## Set up a clone

Run these steps from the repo root.

1. Restore the skills from the lock file. Also run this command if a pull deletes your skills, which happens once when you pull past the commit that stopped tracking them:

   ```bash
   npx skills install -a claude-code
   ```

2. Copy `CLAUDE.local.md` from another clone.

3. Create `.claude/settings.local.json`. It asks before `gh pr merge`. If the file exists, merge this key into it:

   ```json
   {
     "permissions": {
       "ask": ["Bash(gh pr merge *)"]
     }
   }
   ```

4. Install the `post-checkout` hook from the next section.

5. Start Claude Code and run `/memory`. Check that it lists `CLAUDE.md` and `CLAUDE.local.md`.

## Set up worktrees

A new worktree gets only tracked files, so `CLAUDE.local.md` and the skills are missing from it. Claude Code reads `.claude/settings.local.json` from the main checkout, so that file needs nothing.

Worktrees that Claude Code creates, with `claude -w`, subagents, or the desktop app, get copies of the files that [.worktreeinclude](../.worktreeinclude) lists. Claude Code doesn't run git hooks when it creates a worktree.

Worktrees that you or another tool create with `git worktree add` get symlinks to the main checkout from [scripts/link-worktree.sh](../scripts/link-worktree.sh). A local `post-checkout` hook runs the script. Install the hook once per clone:

```bash
cat > .git/hooks/post-checkout <<'EOF'
#!/bin/sh
# Links the maintainer's gitignored agent files into a new worktree.
# Git passes the null ref as $1 on `git worktree add` and on clone.
case $1 in *[!0]*) exit 0 ;; esac
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE
main=$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)")
[ -x "$main/scripts/link-worktree.sh" ] && "$main/scripts/link-worktree.sh"
exit 0
EOF
chmod +x .git/hooks/post-checkout
```

Symlinked worktrees see skill changes in the main checkout at once. To link a skill that you added after you created a worktree, run `scripts/link-worktree.sh` in that worktree. Copied worktrees keep the skills from the time that Claude Code created them.

## Update the skills

[scripts/update-skills.sh](../scripts/update-skills.sh) wraps `npx skills update` and needs `gh`, logged in. Work on a branch from `main`.

1. See what changed upstream. This command changes nothing:

   ```bash
   scripts/update-skills.sh --check
   ```

2. Update every skill to upstream `main`:

   ```bash
   scripts/update-skills.sh
   ```

3. Open the compare links that the script prints, and review the changes. Skills run with full agent permissions.
4. Commit `skills-lock.json` and open a PR.

Upstream renames a skill by deleting it and adding the new name. For a deleted skill, the script prints its last upstream commit, which usually names the replacement.

## Add or remove a skill

```bash
npx skills add mattpocock/skills -a claude-code -y -s <name>
npx skills remove -y <name>
```

Then rerun `/setup-matt-pocock-skills` to regenerate `docs/agents/`. Tell it to write its `## Agent skills` block in `CLAUDE.local.md`, because its own rule edits the committed `CLAUDE.md`. Commit `skills-lock.json` and the files the rerun writes.

## Check a Codex release

After a Codex CLI release, run `/check-codex-updates`. The skill's `SKILL.md` describes the report and what to change.
