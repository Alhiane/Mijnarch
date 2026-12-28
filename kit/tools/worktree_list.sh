#!/usr/bin/env bash
# Lists git worktrees with branch, last commit age and whether the branch is merged into the base branch, so merged ones can be removed.
# Usage: tools/worktree_list.sh [--base <branch>]    default base: main
# MERGED also shows for a new branch with no commits yet, and squash merges show as open. Look before you remove.
# Remove a merged one: git worktree remove <path> && git branch -d <branch>
set -u
BASE=main
if [ "${1:-}" = "--base" ]; then BASE="${2:?--base needs a branch}"; fi
cd "$(git rev-parse --show-toplevel)"
git rev-parse --verify -q "$BASE" >/dev/null || { echo "base branch $BASE not found" >&2; exit 2; }
printf '%-8s %-32s %-16s %s\n' STATE BRANCH "LAST COMMIT" PATH
path=""; branch=""; head=""
emit() {
  [ -n "$path" ] || return 0
  local state=open age
  age="$(git -C "$path" log -1 --format=%cr 2>/dev/null || echo unknown)"
  if [ -z "$branch" ]; then state=detached
  elif [ "$branch" = "$BASE" ]; then state=base
  elif git merge-base --is-ancestor "$head" "$BASE" 2>/dev/null; then state=MERGED
  fi
  printf '%-8s %-32s %-16s %s\n' "$state" "${branch:-(detached)}" "$age" "$path"
}
while IFS= read -r line; do
  case "$line" in
    "worktree "*) emit; path="${line#worktree }"; branch=""; head="" ;;
    "HEAD "*) head="${line#HEAD }" ;;
    "branch "*) branch="${line#branch refs/heads/}" ;;
  esac
done < <(git worktree list --porcelain; echo)
emit
