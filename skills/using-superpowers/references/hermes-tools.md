# Hermes Agent Tool Mapping

This file maps the platform-agnostic actions used in Superpowers skills to Hermes Agent tool calls.

## Skill Invocation

| Action | Hermes Tool |
|--------|-------------|
| Invoke a skill | `skill_view(name='<skill-name>')` |
| Load a skill reference file | `skill_view(name='<skill-name>', file_path='references/<file>.md')` |
| List available skills | `skills_list()` |

## File Operations

| Action | Hermes Tool |
|--------|-------------|
| Read a file | `read_file(path='...')` |
| Write/create a file | `write_file(path='...', content='...')` |
| Edit a file | `patch(path='...', old_string='...', new_string='...')` |
| Search files | `search_files(pattern='...', path='...')` |

## Execution

| Action | Hermes Tool |
|--------|-------------|
| Run a shell command | `terminal(command='...', timeout=60)` |
| Dispatch subagents | `delegate_task(tasks=[{"goal": "...", "context": "..."}])` |
| Track tasks | `todo(todos=[{"id": "t1", "content": "...", "status": "pending"}])` |

## Context & Config

| Action | Hermes Tool |
|--------|-------------|
| Analyze an image | `vision_analyze(image_path='...')` |
| Send a message | `send_message(platform='telegram', chat_id='...', text='...')` |

## Notes

- `delegate_task` default max concurrency: **3** (configurable via `delegation.max_concurrent_children` in config.yaml)
- Skills live in `~/.hermes/skills/<category>/<name>/SKILL.md`
- User instructions file: `HERMES.md` or `SOUL.md` (HERMES.md loaded first if present in CWD)
