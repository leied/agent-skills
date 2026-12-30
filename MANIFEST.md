# Manifest

Every skill is a symlink into a pinned upstream git submodule under `vendor/`.

## Submodules

| Submodule | Upstream | Commit | License |
|---|---|---|---|
| `vendor/superpowers` | https://github.com/obra/superpowers.git | `522986dabe61efd8bee711a6ffe30df679cf6195` | MIT |
| `vendor/trailofbits` | https://github.com/trailofbits/skills.git | `c8b882174a4a67ef0ff56ea9eb1f02fd62e764e5` | CC-BY-SA-4.0 |
| `vendor/cloudflare` | https://github.com/cloudflare/skills.git | `632f781b4a1f889050af7dbf70e83375135ba1ad` | Apache-2.0 |
| `vendor/ponytail` | https://github.com/DietrichGebert/ponytail.git | `c01848810e995f356b91dfcf5d1d24fa8c5dda67` | MIT |
| `vendor/anthropic` | https://github.com/anthropics/skills.git | `719bc4d770751e89b8937629f83a2f87bcdef070` | Apache-2.0 (LICENSE.txt in skill) |
| `vendor/impeccable` | https://github.com/pbakaus/impeccable.git | `98b3a9d307d5e2477bac5fba66b557c8728bf3ad` | Apache-2.0 |
| `vendor/floorisground` | https://github.com/FloorIsGround/skills.git | `a029775dc2cd0ea324bac48be0fe52b046f60410` | MIT |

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
| `colab-training-operations` | floorisground | `colab-training-operations` |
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
