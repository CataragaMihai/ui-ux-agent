# UI/UX agent for Claude Code

A design-engineer agent for [Claude Code](https://claude.com/claude-code). Give it a UI job and it plans with you, designs, builds to strict rules, adds motion, then opens the result in a real browser and audits it before calling it done.

It scales to the job. "Make me a launch site" gets an interview, a visual options board, a `DESIGN.md` for your approval and a full audit. "Fix the padding on this card" gets a quick look at the spot it changed.

## Install

```bash
git clone https://github.com/CataragaMihai/ui-ux-agent.git
cd ui-ux-agent
./install.sh
```

Restart Claude Code, then type `/ui-ux`.

The installer copies `agents/ui-ux.md` into `~/.claude/agents/` and every folder in `skills/` into `~/.claude/skills/` (or `$CLAUDE_CONFIG_DIR` if you set it). It never overwrites a skill you already have. Run `./install.sh --force` to replace those too; your old copies get backed up to `~/.claude/backups/` first.

**Requirements**
- Claude Code.
- Python 3, for the font and palette search in `ui-ux-pro-max`.
- A browser Claude can drive, for the audit screenshots: [Claude in Chrome](https://claude.com/chrome), or Playwright (`npm i -g @playwright/cli`; see `skills/playwright-cli/`).

**Uninstall:** delete `~/.claude/agents/ui-ux.md` and the skill folders listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md), plus `~/.claude/skills/ui-ux`.

## Use

| You type | What happens |
|---|---|
| `/ui-ux build a landing page for my coffee roastery` | It picks the level itself (here: full build) |
| `/ui-ux full`, `/ui-ux feature`, `/ui-ux tweak` | Forces the level |
| "use the ui-ux agent to audit `localhost:3000`" | Runs as a subagent: design audit, browser QA, worst-case data or an accessibility pass, read-only if you say so |

## How it works

### Flow

```
READ → LEVEL → ASK → PLAN → READ SPECIALISTS → BUILD → AUDIT → FIX (≤2 loops) → REPORT → RETRO
```

1. **Reads first:** your `DESIGN.md`, project `CLAUDE.md` and existing code. It reuses your tokens and components instead of starting a parallel system.
2. **Picks a level** and says which one it picked.
3. **Interviews you** at that level's depth. It never decides a crucial design question for you.
4. **Plans** in `DESIGN.md`: the intent, the visual direction, the intensity dial, the signature moments, and the *skill plan*, which lists the specialist skills this job needs and why.
5. **Builds** with five core tools plus the specialists it routed.
6. **Audits the rendered page** at 375, 768 and 1440 px, then fixes what it finds, at most twice.
7. **Reports** in a fixed format and ends with a **retro**: what was weak, plus proposed edits to the agent itself for you to approve.

### Levels

| Level | When | Interview | Audit |
|---|---|---|---|
| **Full build** | New site, page or redesign | Deep, in rounds, with a 2-3 direction options board, ending in `DESIGN.md` | Everything, plus an independent critique |
| **Feature** | New section or component on a site with `DESIGN.md` | 2-5 questions | The feature on mobile and desktop |
| **Tweak** | Spacing, color, copy, a bug | None unless ambiguous | The changed spot |

### Intensity dial (1-5)

The dial is read from your words and confirmed in the interview. A vague prompt starts at 3.

| | 1 Quiet | 2 Refined | 3 Distinctive | 4 Bold | 5 Explosive |
|---|---|---|---|---|---|
| Cues | minimal, docs | elegant, premium | modern brand, shop | vibrant, launch | wild, experimental |
| Motion | feedback only | gentle | one orchestrated load | choreographed, scroll | showpiece, 3D if justified |

Product surfaces (dashboards, checkouts, forms, settings) stay at 1-2 whatever the brand pages do.

### Five core tools (`skills/ui-ux/`)

| Tool | Job |
|---|---|
| **Plan** | Interview, dial, visual options board, signature moments, skill plan, `DESIGN.md` |
| **Design** | [Impeccable](https://github.com/pbakaus/impeccable), read in full: direction, typography, color, layout, the AI-slop test |
| **Rules** | The numbers: spacing, radius, type scale, contrast, states, forms, responsive, i18n, accessibility, UX writing |
| **Motion** | Motion by dial: feedback, transitions, springs, gestures, reduced motion |
| **Audit** | AI-tell audit, prompt-fit audit, wow-moment gate, rendered QA, worst-case data, accessibility, independent critique |

### Specialists (39 bundled skills)

Specialists are read **whole** when the brief calls for them and never summarized into the core. For example, apple-design handles depth and physical motion, emil-design-eng handles polish, the motion skills handle scroll storytelling, and the taste skills cover named aesthetics. To prove it actually used them, the agent's report includes a **skill ledger**: one concrete change each file made to the build.

### What makes it different

- **Signature moments get art-directed per viewport.** Scaling the phone layout up to desktop counts as a defect.
- **The wow-moment gate.** Signature moments are checked with a frame-by-frame scrub, a check that the moment still has presence on desktop, and a "would you screenshot it?" test.
- **Evidence or it isn't done.** Nothing passes as "looks good" without a rendered check, and the report lists what it couldn't test.
- **Thirteen rulings** settle conflicts between the source skills, for example when bounce is allowed, when fonts on the banned list are fine, and why readability always wins.

## Customize

- **House rules** are at the bottom of `skills/ui-ux/AGENT.md`. Edit them to match how you work.
- **Project rules beat agent rules.** A project's `DESIGN.md` or `CLAUDE.md` overrides the agent.
- The agent improves through its retros. When you approve an edit, bump the version and log it in `skills/ui-ux/README.md`.

## Repo layout

```
install.sh                 installer (no-overwrite by default)
agents/ui-ux.md            the subagent: Claude can hand UI work to it
skills/ui-ux/              the agent
  SKILL.md                 /ui-ux entry point
  AGENT.md                 full definition: flow, levels, dial, rulings, report format
  plan/ rules/ motion/ audit/   core tools
  sources/impeccable/      the design lead (Impeccable + 8 references), sources/shape/
  README.md                source map and change log
skills/<39 others>/        the specialist skills it routes to
licenses/                  upstream license texts
THIRD_PARTY_NOTICES.md     where each skill comes from
```

## Known limits

- `gstack-design-review` is used as a checklist only. Its runtime isn't bundled; install [gstack](https://github.com/garrytan/gstack) to run it as a full skill.
- Paid image generation is never used without your approval for each batch.
- If you already had one of the bundled skills, your version is the one in use unless you install with `--force`.

## Credits and license

The agent (`agents/` and `skills/ui-ux/`, except `sources/`) is MIT, see [LICENSE](LICENSE). The bundled skills belong to their authors: Paul Bakaus (Impeccable), Emil Kowalski, Leonxlnx (taste-skill), Affaan Mustafa (everything-claude-code), Addy Osmani, Matt Pocock, Garry Tan (gstack), Next Level Builder (ui-ux-pro-max), Siqi Chen (humanizer), Vercel and Microsoft. They are used under their MIT and Apache-2.0 licenses; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
