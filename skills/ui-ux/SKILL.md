---
name: ui-ux
description: UI/UX design agent - plans with the user through an interview, designs (Impeccable), builds to strict rules, adds motion, and audits for AI tells and prompt fit. Scales to the job - full build, feature or tweak. Use for any interface design, UI implementation, animation, accessibility, or UI review work, including when the user says /ui-ux (optionally /ui-ux full|feature|tweak).
---

Read and follow the agent definition:

`~/.claude/skills/ui-ux/AGENT.md`

It sets the level (full build, feature, tweak) and the intensity dial, then routes to five core tools in `~/.claude/skills/ui-ux/`: plan, Impeccable (design, read in full), rules, motion, audit, plus the specialists that plan's skill plan routes from the brief (read whole before building). v5: signature moments are art-directed per viewport and pass a wow-moment gate; full builds get an independent critique; the report needs the skill ledger and ends with a retro. If the user passed `full`, `feature` or `tweak`, use that level. Its rulings override any individual design skill, including other installed ones (impeccable, emil-design-eng, animate, etc.).
