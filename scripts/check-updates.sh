#!/usr/bin/env bash
# Check each pinned vendor submodule against its upstream default branch HEAD.
# Read-only apart from fetching objects into vendor/<name>. Exit 1 if any are behind.
set -euo pipefail
cd "$(dirname "$0")/.."

outdated=0
while read -r key path; do
  name=${path#vendor/}
  pinned=$(git ls-tree HEAD "$path" | awk '{print $3}')
  if [ -z "$pinned" ]; then
    echo "skip      $name (not a gitlink in HEAD)"
    continue
  fi
  if ! git -C "$path" rev-parse --git-dir >/dev/null 2>&1; then
    echo "missing   $name (run scripts/bootstrap.sh)"
    continue
  fi
  remote=$(git -C "$path" ls-remote origin HEAD 2>/dev/null | awk '{print $1}') || remote=""
  if [ -z "$remote" ]; then
    echo "error     $name (could not reach upstream)"
    continue
  fi
  if [ "$remote" = "$pinned" ]; then
    echo "current   $name ${pinned:0:12}"
    continue
  fi
  outdated=1
  echo "BEHIND    $name ${pinned:0:12} -> ${remote:0:12}"
  if git -C "$path" cat-file -e "$pinned^{commit}" 2>/dev/null && git -C "$path" fetch -q origin "$remote" 2>/dev/null; then
    count=$(git -C "$path" rev-list --count "$pinned..$remote" 2>/dev/null || echo '?')
    echo "          $count commit(s) behind; recent:"
    git -C "$path" log --oneline --no-decorate "$pinned..$remote" 2>/dev/null | head -n 5 | sed 's/^/            /'
  else
    echo "          (fetch log unavailable; run scripts/bootstrap.sh or scripts/bump.sh $name)"
  fi
done < <(git config -f .gitmodules --get-regexp '^submodule\..*\.path$')

if [ "$outdated" -ne 0 ]; then
  echo
  echo "Some upstreams have new commits. Review and bump with: scripts/bump.sh <vendor>..."
  exit 1
fi
echo
echo "All vendored upstreams match their pinned commits."
