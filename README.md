# agent skills

Submodule-based source of truth for the skills installed across all agents on this machine.
Formerly the static `~/Skills` package (pinned 2026-11-20); now `~/Skills` is a symlink to
`~/Projects/skills`.

## Layout

```
vendor/                 pinned upstream git submodules (see MANIFEST.md)
  superpowers/          obra/superpowers
  trailofbits/          trailofbits/skills
  cloudflare/           cloudflare/skills
  ponytail/             DietrichGebert/ponytail
  anthropic/            anthropics/skills
  impeccable/           pbakaus/impeccable (partial + sparse: skill dirs only)
  floorisground/        FloorIsGround/skills (allowlist: colab-training-operations)
  just-my-skills/       Master0fFate/just-my-skills (allowlist: see MANIFEST.md)
  neon/                 neondatabase/agent-skills (allowlist: neon, neon-postgres)
  modal/                modal-labs/modal-client (skill: py/modal/skills/modal)
  edlei/                self-authored local skills (sabotage-audit)
skills/<name>           relative symlinks -> vendor/... (the allowlist agents see)
impeccable/<agent>/     per-agent impeccable builds -> vendor/impeccable
install.fish            idempotent symlink fan-out into all agent dirs
scripts/bootstrap.sh    fetch all pinned submodules (sparse for impeccable)
```

## Fresh machine / devbox

```bash
git clone <private-remote> ~/Projects/skills
cd ~/Projects/skills
scripts/bootstrap.sh
fish install.fish
```

Then restart the agents. `install.fish` links into `~/.agents/skills` (Codex/pi),
`~/.claude/skills`, `~/.config/opencode/skills`, `~/.cursor/skills`, `~/.copilot/skills`,
and `~/.hermes/skills`. It never overwrites a real directory; remove existing copies
(or move them to `.trash`) before rerunning if you want them replaced by symlinks.

## Updating

One submodule per **upstream repo** (8 total), not one per skill — a single upstream repo
publishes many skill folders and carries its own scripts, licenses and history.

Pinned to the audited commits in `MANIFEST.md`. Check for upstream drift with:

```bash
scripts/check-updates.sh   # exit 1 if any vendor is behind upstream HEAD
```

To bump a source deliberately (review the log/diff stat at the prompt):

```bash
scripts/bump.sh cloudflare           # or: scripts/bump.sh --yes cloudflare
```

`bump.sh` fetches upstream HEAD, prints the new commits and changed files, and only then
commits; it also updates the commit column in `MANIFEST.md` and reruns `fish install.fish`.
The equivalent manual procedure is:

```bash
git -C vendor/<name> fetch
git -C vendor/<name> checkout <new-sha>
git add vendor/<name>        # records the new gitlink
# inspect diff, re-run audit scan, then:
git commit -m "bump <name> skills"
fish install.fish
```

Avoid `git submodule update --remote`: it jumps to upstream HEAD unreviewed and can pull
new hooks/scripts/instructions. If you do use it, review `git diff` in the submodule and
re-run the prompt-injection/hidden-content scan before committing.

## Security notes

- Only `skills/*` symlinks are agent-visible; everything else in the submodules is inert.
- Impeccable telemetry is off via `~/.impeccable/config.json`; do not run `impeccable login`
  (it uploads DESIGN.md/reports by default). Its engine binary downloads per-OS into
  `~/.impeccable/bin` with checksum verification — don't sync that directory between machines.
- `music-video` (just-my-skills) ships optional local Python helpers (`assets/analyze.py` uses librosa/numpy; `assets/words.py` downloads and runs `openai/whisper-large-v3-turbo` via transformers). Neither runs on install; review before running and ask before large model downloads. Its `examples/` include song-specific references (title "Been Alone Until You" by prlxx) and are historical examples, not reusable assets.
- `just-my-skills` is MIT; only the allowlisted skills are linked (`retrofit`, `calibrate-how-we-work`, `uncluttered-design`, `explain`, `deep-work`, `music-video`). Some unlinked skills in that upstream carry third-party/visual-reference material outside MIT (Humanizer, Design With Intent, Bethesda frame, Fate UI screenshot) — do not expose those without re-reviewing licensing.
- `modal` is pinned from `modal-labs/modal-client` as the `modal` skill. The repo exposes the upstream `SKILL.md`; the Modal CLI separately generates local docs/references. `install.fish` skips an existing real directory at `~/.agents/skills/modal` rather than replacing it; move that directory to `.trash` if you want the repo symlink instead.
- Never sync agent state (`~/.claude`, `~/.codex`, `~/.config/opencode/opencode.json`, auth
  tokens, history, memories) — only this repo.
