# UI/UX agent: source map

Entry point: [AGENT.md](AGENT.md). The `/ui-ux` skill ([SKILL.md](SKILL.md)) and the `ui-ux` subagent (`~/.claude/agents/ui-ux.md`) both load it.

## Layout

| Path | What |
|---|---|
| `AGENT.md` | The agent: flow, levels, intensity dial, core tools, specialist routing, signature moments, report format, retro, rulings, house rules |
| `plan/SKILL.md` | Core tool: interview, dial, visual options board, signature moments (art-directed per viewport), skill plan (routing table), `DESIGN.md` |
| `sources/impeccable/` | Core tool **Design**: Impeccable's SKILL.md (read in full) and its 8 references (see `sources/impeccable/SOURCE.md`) |
| `sources/shape/SKILL.md` | Impeccable's feature-brief interview, used by its craft flow |
| `rules/SKILL.md` | Core tool: the numeric spec, states, forms, responsive, accessibility, UX writing |
| `motion/SKILL.md` | Core tool: motion by dial, feedback, timing, springs, gestures, reduced motion |
| `audit/SKILL.md` | Core tool: AI-tell audit, prompt-fit audit, rendered QA, worst cases, wow-moment gate, independent critique, report with skill ledger |

## Where the core tools come from

The core tools compress these sources into principles, numbers and gates. The specifics stay in the specialist skills, which are read whole when the skill plan routes them (ruling 13).

| Core tool | Built from |
|---|---|
| Plan | Impeccable (teach, craft, shape), grilling, frontend-design-direction |
| Design | Impeccable, as is |
| Rules | frontend-ui-engineering, accessibility, frontend-a11y, design-system, make-interfaces-feel-better, break-ui, Impeccable's references |
| Motion | animate, emil-design-eng, apple-design, make-interfaces-feel-better, Impeccable's motion and interaction references |
| Audit | browser-qa, break-ui, make-interfaces-feel-better, emil-design-eng, design-system, gstack-design-review, web-design-guidelines, Impeccable's critique |

Specialists routed from the brief: aesthetic presets (minimalist-ui, industrial-brutalist-ui, high-end-visual-design, design-taste-frontend-v2, stitch-design-taste, gpt-taste, redesign-existing-projects), motion (motion-foundations, motion-patterns, motion-advanced, improve-animations, review-animations, find-animation-opportunities, animation-vocabulary), image-led builds (imagegen-frontend-web, image-to-code), platform (mobile-native, liquid-glass-design, swiftui-patterns, frontend-patterns), plus ui-ux-pro-max (searchable font and palette data), prototype-throwaway, performance-optimization, playwright-cli and humanizer.

## Conflicts resolved

See the rulings in [AGENT.md](AGENT.md). In short: input feedback may animate (the keyboard ban covers repeated commands only); bounce only for physical or playful objects; the banned-font list yields to brand and brief; expressive-page rules don't govern product surfaces; no mandatory GSAP, randomization, images or presets.

## Known gaps

- `gstack-design-review` is used as a checklist only. Its runtime (`~/.claude/skills/gstack/...`) is not included; install [gstack](https://github.com/garrytan/gstack) if you want to run it as a full skill.
- `animate` mentions a `pick-ui-library` skill that is not included. Use an accessible component library from your stack instead.

## Maintenance

Change a core tool only after an observed failure or a confirmed success. The usual source is the retro at the end of a project: the agent proposes edits, you approve them, and the version goes up (minor for calibration, major for structure). Specialist skills are routed, never distilled into a core. Keep each core tool at about 2,000-3,000 words. After editing, check that every `~/.claude/skills/...` path still exists.

## Change log

- **v4** (2026-10-30): designed as an agent rather than a set of compressed skills. Three levels (full build, feature, tweak), intensity dial 1-5, five core tools with Impeccable as Design, deep interview with a visual options board, `DESIGN.md`, AI-tell and prompt-fit audits.
- **v5** (2026-10-31): after a full-build test that was polished on the phone but thin on desktop, with matching specialists skipped mid-build. Specialists routed from the brief into a skill plan and read whole before building; proof-of-reading skill ledger; wow-moment gate with per-viewport art direction; independent critique on full builds; required report format; retro with versioned edits.
- **v5.1** (2026-11-11, public release 2026-11-26): calibration of house rules; generalized for public use.
