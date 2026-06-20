# obra-superpowers-hermes

The [obra/superpowers](https://github.com/obra/superpowers) methodology, faithfully ported to [Hermes Agent](https://github.com/NousResearch/hermes-agent).

15 behavior-shaping skills that enforce proven development practices — TDD, systematic debugging, structured planning, parallel agent dispatch, and code review — by embedding discipline directly into the agent's context.

## Why This Fork

Every existing Hermes port of superpowers had one or more of these problems:

| Problem | Labhund fork | ardhaecosystem fork | This repo |
|---------|:---:|:---:|:---:|
| `Skill` tool (Claude Code-only) still referenced | ❌ | ✅ removed | ✅ removed |
| False "auto-injection is the primary mechanism" claim | ❌ | ❌ | ✅ fixed |
| `EnterPlanMode` / `TodoWrite` (CC-only tools) present | ❌ | ✅ removed | ✅ removed |
| `metadata.hermes` block in frontmatter | ❌ | ✅ | ✅ |
| `references/hermes-tools.md` (obra's per-platform design) | ❌ | ❌ | ✅ added |
| Skill descriptions follow `hermes-agent-skill-authoring` spec | ❌ | partial | ✅ |
| "Activates" auto-trigger language removed | ❌ | ❌ | ✅ fixed |

## The 15 Skills

| Skill | When to Invoke |
|-------|---------------|
| **using-superpowers** | Start of every conversation |
| **brainstorming** | Before writing any code |
| **writing-plans** | After design is approved |
| **subagent-driven-development** | Executing a written plan (fresh subagent per task) |
| **executing-plans** | Executing a plan in current session |
| **dispatching-parallel-agents** | Independent tasks that can run concurrently |
| **test-driven-development** | During implementation |
| **systematic-debugging** | Diagnosing any failure |
| **verification-before-completion** | Before claiming a fix is done |
| **requesting-code-review** | Before merging |
| **receiving-code-review** | Responding to review feedback |
| **using-git-worktrees** | Parallel branch development |
| **finishing-a-development-branch** | When tasks are complete |
| **writing-skills** | Creating new skills |
| **superpower-usage** | Navigating between skills |

## Installation

```bash
git clone https://github.com/774frank1/obra-superpowers-hermes.git
cd obra-superpowers-hermes
bash install.sh
```

Then add one line to your `~/.hermes/SOUL.md`:

```
## Superpowers
每次对话开始必须 skill_view(name='using-superpowers')。
```

## How It Works

Skills speak in actions ("dispatch a subagent", "read a file") rather than naming any one runtime's tools. `skills/using-superpowers/references/hermes-tools.md` maps every action to the correct Hermes tool call (`skill_view`, `write_file`, `terminal`, `delegate_task`, etc.).

Invoke skills explicitly with `skill_view(name='<skill-name>')`. The `using-superpowers` skill teaches the 1% rule: if there is even a 1% chance a skill applies, you must invoke it before acting.

## Credits

- **[Jesse Vincent / obra](https://github.com/obra/superpowers)** — original Superpowers methodology and all core skills
- **[Humanth Shashani / ardhaecosystem](https://github.com/ardhaecosystem/superpowers-hermes)** — initial Hermes Agent port
- **[Caspian Chia](https://github.com/774frank1)** — Hermes-native fixes: `hermes-tools.md` reference, corrected invocation model, frontmatter compliance, description format

## License

MIT — see [LICENSE](LICENSE)
