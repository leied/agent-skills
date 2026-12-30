#!/usr/bin/env bash
# Deliberately bump one or more vendored submodules to their upstream default branch HEAD.
# Shows the upstream log + diff stat and asks before committing each bump.
# Updates MANIFEST.md commit column and re-runs fish install.fish after commits.
#
# Usage: scripts/bump.sh [--yes] <vendor>...   (vendor name like cloudflare, or "all")
#   --yes  commit without prompting (review the diff output yourself first!)
set -euo pipefail
cd "$(dirname "$0")/.."

yes=0
args=()
for arg in "$@"; do
  case "$arg" in
    --yes|-y) yes=1 ;;
    -h|--help)
      sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    -*) echo "unknown option: $arg" >&2; exit 2 ;;
    *) args+=("$arg") ;;
  esac
done
if [ "${#args[@]}" -eq 0 ]; then
  echo "usage: scripts/bump.sh [--yes] <vendor>... (or: all)" >&2
  exit 2
fi

# Available submodule paths.
paths=()
while read -r _key path; do paths+=("$path"); done < <(git config -f .gitmodules --get-regexp '^submodule\..*\.path$')

targets=()
for arg in "${args[@]}"; do
  if [ "$arg" = all ]; then
    targets=("${paths[@]}")
    break
  fi
  path="vendor/${arg#vendor/}"
  found=0
  for p in "${paths[@]}"; do [ "$p" = "$path" ] && found=1; done
  if [ "$found" -ne 1 ]; then
    echo "unknown vendor: $arg (expected one of: ${paths[*]#vendor/})" >&2
    exit 2
  fi
  targets+=("$path")
done

committed=0
for path in "${targets[@]}"; do
  name=${path#vendor/}
  if ! git -C "$path" rev-parse --git-dir >/dev/null 2>&1; then
    echo "skip      $name (not initialized; run scripts/bootstrap.sh)"
    continue
  fi
  if [ -n "$(git -C "$path" status --porcelain)" ]; then
    echo "skip      $name (dirty working tree in $path)" >&2
    continue
  fi
  old=$(git ls-tree HEAD "$path" | awk '{print $3}')
  if [ -z "$old" ]; then
    echo "skip      $name (no gitlink in HEAD)"
    continue
  fi
  if ! git -C "$path" fetch -q origin; then
    echo "skip      $name (fetch failed)" >&2
    continue
  fi
  new=$(git -C "$path" ls-remote origin HEAD 2>/dev/null | awk '{print $1}') || new=""
  if [ -z "$new" ]; then
    echo "skip      $name (could not resolve upstream HEAD)" >&2
    continue
  fi
  if [ "$new" = "$old" ]; then
    echo "current   $name ${old:0:12}"
    continue
  fi

  git -C "$path" -c advice.detachedHead=false checkout -q "$new"
  echo
  echo "== $name: ${old:0:12} -> ${new:0:12} =="
  git -C "$path" log --oneline --no-decorate "$old..$new" | head -n 20 | sed 's/^/  /'
  total=$(git -C "$path" rev-list --count "$old..$new")
  if [ "$total" -gt 20 ]; then echo "  ... and $((total - 20)) more commit(s)"; fi
  echo "  -- changed files --"
  git -C "$path" diff --stat "$old" "$new" | sed 's/^/  /'

  ans=y
  if [ "$yes" -ne 1 ]; then
    read -r -p "Commit bump for $name? [y/N] " ans || ans=n
  fi
  case "$ans" in
    y|Y|yes|YES) ;;
    *)
      git -C "$path" -c advice.detachedHead=false checkout -q "$old"
      echo "reverted  $name (not committed)"
      continue
      ;;
  esac

  # Keep MANIFEST.md's commit column in sync.
  if [ -f MANIFEST.md ] && OLD="$old" NEW="$new" VPATH="$path" perl -pi -e \
    'BEGIN{$p=$ENV{VPATH};$o=$ENV{OLD};$n=$ENV{NEW}} if (index($_, "| `$p` |") >= 0) { s/`\Q$o\E`/`$n`/ }' MANIFEST.md; then
    git add MANIFEST.md
  fi
  git add "$path"
  git commit -q -m "bump $name skills to ${new:0:12}"
  echo "committed $name"
  committed=$((committed + 1))
done

echo
if [ "$committed" -eq 0 ]; then
  echo "No bumps committed."
  exit 0
fi
if command -v fish >/dev/null 2>&1; then
  fish install.fish
else
  echo "fish not found; run install.fish to relink skills."
fi
echo "Review the new commits, then push. If upstream added skills, also add allowlist"
echo "symlinks under skills/ and rows in MANIFEST.md."
