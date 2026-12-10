# Maintaining the agent setup

The maintainer's coding-agent setup is a personal skills plugin installed at user scope, the pstack plugin, and two gitignored files: `CLAUDE.local.md` and `.claude/settings.local.json`. Contributors don't need any of it. The only skill that this repo tracks is `check-codex-updates`.

## Set up a clone

1. Copy `CLAUDE.local.md` from another clone.
2. Create `.claude/settings.local.json`. It asks before `gh pr merge`. If the file exists, merge this key into it:

   ```json
   {
     "permissions": {
       "ask": ["Bash(gh pr merge *)"]
     }
   }
   ```

3. Start Claude Code and run `/memory`. Check that it lists `CLAUDE.md` and `CLAUDE.local.md`.

How a worktree gets `CLAUDE.local.md` depends on where the worktree is:

- In a worktree under `.claude/worktrees/`, Claude Code loads the main checkout's `CLAUDE.local.md`, because the main checkout is a parent folder. Don't copy the file into these worktrees with `.worktreeinclude`. A copy loads a second time and keeps its old text after you edit the main checkout's file.
- In a worktree outside `.claude/worktrees/`, such as one from `git worktree add ../<name>`, run this command in the worktree root to link the file:

  ```sh
  ln -s "$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)")/CLAUDE.local.md" .
  ```

Claude Code reads `.claude/settings.local.json` from the main checkout, so worktrees need no copy of that file.

## Check a Codex release

After a Codex CLI release, run `/check-codex-updates`. The skill's `SKILL.md` describes the report and what to change.
