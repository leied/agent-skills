#!/usr/bin/env bash
# Fetch all pinned submodules. Safe to rerun.
# vendor/impeccable is a ~1GB repo, so it is cloned as a partial + sparse checkout
# of only the three skill builds (.claude / .agents / .hermes).
set -euo pipefail
cd "$(dirname "$0")/.."

git submodule update --init --recursive \
  vendor/superpowers vendor/trailofbits vendor/cloudflare vendor/ponytail vendor/anthropic vendor/floorisground vendor/just-my-skills vendor/neon vendor/modal

if [ ! -f vendor/impeccable/.git ] && [ ! -d .git/modules/vendor/impeccable ]; then
  sha=$(git ls-tree HEAD vendor/impeccable | awk '{print $3}')
  url=$(git config -f .gitmodules --get submodule.vendor/impeccable.url)
  rm -rf vendor/impeccable
  git clone -q --filter=blob:none --no-checkout "$url" vendor/impeccable
  git -C vendor/impeccable sparse-checkout init --cone
  git -C vendor/impeccable sparse-checkout set \
    .claude/skills/impeccable .agents/skills/impeccable .hermes/skills/impeccable
  git -C vendor/impeccable fetch -q origin "$sha" || git -C vendor/impeccable fetch -q origin
  git -C vendor/impeccable -c advice.detachedHead=false checkout -q "$sha"
  git submodule init vendor/impeccable >/dev/null 2>&1 || true
fi

echo "vendor submodules ready. Next: fish install.fish"
