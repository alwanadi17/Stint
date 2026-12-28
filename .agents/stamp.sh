#!/bin/sh
# Evidence stamp: identifies the exact code a test run or screenshot was taken on.
# `tree` covers uncommitted and untracked changes; PLAN.md is left out because
# the roles write to it after the stamp is taken. Run from anywhere in the repo.
cd "$(git rev-parse --show-toplevel)" || exit 1
x() { git "$@" -- . ':!PLAN.md' ':!PLAN-archive.md'; }
tree=$({ x diff HEAD; x ls-files -oz --exclude-standard | xargs -0 cat; } | sha1sum | cut -c1-7)
echo "commit $(git rev-parse --short HEAD) · tree $tree"
