# Manifest

Every skill is a symlink into a pinned upstream git submodule under `vendor/`.

## Submodules

| Submodule | Upstream | Commit | License |
|---|---|---|---|
| `vendor/superpowers` | https://github.com/obra/superpowers.git | `22f0b463e7a5e579904dd6211a520321035526f7` | MIT |
| `vendor/trailofbits` | https://github.com/trailofbits/skills.git | `149d7b21f4067765b82e67029730b42d228ef4b4` | CC-BY-SA-4.0 |
| `vendor/cloudflare` | https://github.com/cloudflare/skills.git | `47dfc2ce969bf62acf8bc231198ade4bb02712e0` | Apache-2.0 |
| `vendor/ponytail` | https://github.com/DietrichGebert/ponytail.git | `96608e078b2d5ea607c5c3b8b5a54d1c1fba6846` | MIT |
| `vendor/anthropic` | https://github.com/anthropics/skills.git | `e4bb5d960d87126ff3b3a8af1a104b7db67560ba` | Apache-2.0 (LICENSE.txt in skill) |
| `vendor/impeccable` | https://github.com/pbakaus/impeccable.git | `b49177d32788f2dc585c42831d845dacf1ebed2c` | Apache-2.0 |

## Exposed skills (allowlist)

Only the symlinks below are exposed to agents. Upstream repos contain extra skills, hooks,
and scripts that are intentionally **not** linked; add a symlink + review before exposing more.

| Skill | Source | Path in submodule |
|---|---|---|
| `agents-sdk` | cloudflare | `skills/agents-sdk` |
| `artifacts` | cloudflare | `skills/artifacts` |
| `basin` | cloudflare | `skills/basin` |
| `brainstorming` | superpowers | `skills/brainstorming` |
| `burpsuite-project-parser` | trailofbits | `plugins/burpsuite-project-parser/skills/burpsuite-project-parser` |
| `cf-cli` | cloudflare | `skills/cf-cli` |
| `cloudflare` | cloudflare | `skills/cloudflare` |
| `cloudflare-app-bootstrap` | cloudflare | `skills/cloudflare-app-bootstrap` |
| `cloudflare-email-service` | cloudflare | `skills/cloudflare-email-service` |
| `cloudflare-one` | cloudflare | `skills/cloudflare-one` |
| `cloudflare-one-migrations` | cloudflare | `skills/cloudflare-one-migrations` |
| `codeql` | trailofbits | `plugins/static-analysis/skills/codeql` |
| `diagnosing-superpowers` | superpowers | `skills/diagnosing-superpowers` |
| `differential-review` | trailofbits | `plugins/differential-review/skills/differential-review` |
| `dispatching-parallel-agents` | superpowers | `skills/dispatching-parallel-agents` |
| `durable-objects` | cloudflare | `skills/durable-objects` |
| `executing-plans` | superpowers | `skills/executing-plans` |
| `finishing-a-development-branch` | superpowers | `skills/finishing-a-development-branch` |
| `flagship` | cloudflare | `skills/flagship` |
| `fp-check` | trailofbits | `plugins/fp-check/skills/fp-check` |
| `frameworks-on-cloudflare` | cloudflare | `skills/frameworks-on-cloudflare` |
| `gateway-workers` | cloudflare | `skills/gateway-workers` |
| `k2` | cloudflare | `skills/k2` |
| `modern-python` | trailofbits | `plugins/modern-python/skills/modern-python` |
| `nextjs-on-cloudflare` | cloudflare | `skills/nextjs-on-cloudflare` |
| `ponytail` | ponytail | `skills/ponytail` |
| `ponytail-audit` | ponytail | `skills/ponytail-audit` |
| `ponytail-debt` | ponytail | `skills/ponytail-debt` |
| `ponytail-gain` | ponytail | `skills/ponytail-gain` |
| `ponytail-help` | ponytail | `skills/ponytail-help` |
| `ponytail-review` | ponytail | `skills/ponytail-review` |
| `ponytail-task-to-pr` | ponytail | `skills/ponytail-task-to-pr` |
| `programmable-flow-protection` | cloudflare | `skills/programmable-flow-protection` |
| `receiving-code-review` | superpowers | `skills/receiving-code-review` |
| `requesting-code-review` | superpowers | `skills/requesting-code-review` |
| `sandbox-migrate-to-next` | cloudflare | `skills/sandbox-migrate-to-next` |
| `sandbox-next` | cloudflare | `skills/sandbox-next` |
| `sandbox-stable` | cloudflare | `skills/sandbox-stable` |
| `sarif-parsing` | trailofbits | `plugins/static-analysis/skills/sarif-parsing` |
| `semgrep` | trailofbits | `plugins/static-analysis/skills/semgrep` |
| `sharp-edges` | trailofbits | `plugins/sharp-edges/skills/sharp-edges` |
| `subagent-driven-development` | superpowers | `skills/subagent-driven-development` |
| `supply-chain-risk-auditor` | trailofbits | `plugins/supply-chain-risk-auditor/skills/supply-chain-risk-auditor` |
| `systematic-debugging` | superpowers | `skills/systematic-debugging` |
| `test-driven-development` | superpowers | `skills/test-driven-development` |
| `turnstile-spin` | cloudflare | `skills/turnstile-spin` |
| `using-git-worktrees` | superpowers | `skills/using-git-worktrees` |
| `using-superpowers` | superpowers | `skills/using-superpowers` |
| `variant-analysis` | trailofbits | `plugins/variant-analysis/skills/variant-analysis` |
| `verification-before-completion` | superpowers | `skills/verification-before-completion` |
| `web-perf` | cloudflare | `skills/web-perf` |
| `webapp-testing` | anthropic | `skills/webapp-testing` |
| `workers-best-practices` | cloudflare | `skills/workers-best-practices` |
| `workers-development` | cloudflare | `skills/workers-development` |
| `workers-profiling` | cloudflare | `skills/workers-profiling` |
| `wrangler` | cloudflare | `skills/wrangler` |
| `writing-plans` | superpowers | `skills/writing-plans` |
| `writing-skills` | superpowers | `skills/writing-skills` |

## Not tracked here

- `modal`: installed/updated by the Modal CLI (`modal skills update --global`), not a submodule.
- `impeccable`: three provider builds (`impeccable/claude`, `impeccable/agents`, `impeccable/hermes`)
  link to `.claude/skills/impeccable`, `.agents/skills/impeccable`, `.hermes/skills/impeccable`
  in `vendor/impeccable`.
