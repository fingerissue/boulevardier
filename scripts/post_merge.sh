#!/usr/bin/env bash

set -e

if [[ $# -gt 2 ]]; then
    echo "Usage: $0 [target_branch] [merged_branch]" >&2
    exit 1
fi

if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
    echo "Error: This is not a Git repository." >&2
    exit 1
fi

target_branch="${1:-develop}"
merged_branch="${2:-$(git branch --show-current)}"

if [[ "$target_branch" == "$merged_branch" ]]; then
    echo "Error: Target and merged branches must be different." >&2
    exit 1
fi

if [[ -n "$(git status --porcelain)" ]]; then
    echo "Error: Uncommitted changes detected." >&2
    exit 1
fi

if ! git show-ref --verify --quiet "refs/heads/$target_branch"; then
    echo "Error: Target branch '$target_branch' does not exist." >&2
    exit 1
fi

if ! git show-ref --verify --quiet "refs/heads/$merged_branch"; then
    echo "Error: Merged branch '$merged_branch' does not exist." >&2
    exit 1
fi

git switch "$target_branch"
git pull --ff-only -p
git branch -d "$merged_branch"
