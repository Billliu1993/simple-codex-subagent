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

Worktrees that Claude Code creates get a copy of `CLAUDE.local.md`, because [.worktreeinclude](../.worktreeinclude) lists it. A copy doesn't change when you edit the main checkout's file. Claude Code reads `.claude/settings.local.json` from the main checkout, so that file needs no copy.

## Check a Codex release

After a Codex CLI release, run `/check-codex-updates`. The skill's `SKILL.md` describes the report and what to change.
