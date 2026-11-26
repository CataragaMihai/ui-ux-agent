# Source

- Upstream: https://github.com/pbakaus/impeccable (Apache-2.0, see LICENSE and NOTICE.md)
- Commit: a5db82143c (2026-04-08), files `source/skills/impeccable/` and `source/skills/shape/SKILL.md`
- Why this commit: it matches the Impeccable SKILL.md that claude.ai synced into Claude Code (the sync copied SKILL.md only, so its 8 `reference/` links were broken). Later upstream versions restructured the references.
- Changes made here (2026-10-29, Claude Code): template placeholders (`{{command_prefix}}`, `{{ask_instruction}}`, `{{config_file}}`, `{{model}}`) replaced with agent-neutral wording and relative paths, so Claude Code and Codex can both follow the links. Text otherwise unchanged.
