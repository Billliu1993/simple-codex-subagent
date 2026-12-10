#!/usr/bin/env bash
# Links the maintainer's gitignored agent files from the main checkout into a
# linked worktree, which only gets tracked files: CLAUDE.local.md and each
# installed skill in .claude/skills/. Claude Code already reads
# .claude/settings.local.json from the main checkout, so it isn't linked.
#
#   scripts/link-worktree.sh   run from inside the worktree
#
# The post-checkout hook in docs/maintenance.md runs this on `git worktree add`.
# It is safe to rerun, for example after adding a skill in the main checkout,
# and it never replaces a file that already exists in the worktree.
set -euo pipefail

worktree=$(git rev-parse --show-toplevel)
main=$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)")
[[ $worktree != "$main" ]] || exit 0

link() {
  local rel=$1
  [[ -e $main/$rel && ! -e $worktree/$rel && ! -L $worktree/$rel ]] || return 0
  mkdir -p "$(dirname "$worktree/$rel")"
  ln -s "$main/$rel" "$worktree/$rel"
  echo "link-worktree: linked $rel"
}

link CLAUDE.local.md

# Every skill the main checkout has but git ignores; tracked skills are already
# checked out in the worktree.
for dir in "$main"/.claude/skills/*/; do
  [[ -d $dir ]] || continue
  rel=.claude/skills/$(basename "$dir")
  git -C "$main" check-ignore -q "$rel/" && link "$rel"
done
exit 0
