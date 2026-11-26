---
name: ui-ux-plan
description: Plan a UI before building it - interview the user about their vision, set the intensity dial, show 2-3 visual directions, pick signature moments, route the specialist skills the brief needs (the skill plan), and write DESIGN.md for approval. Use first on any full build (new site, new page, redesign) and, in short form, on a new feature. Part of the shared UI/UX agent.
---

# Plan

Built from Impeccable (teach and craft), shape, grilling, frontend-design-direction and the v3 direction core. The [agent file](../AGENT.md) sets the level, the dial and the rulings; they override anything here.

**Why this tool exists.** Left alone, every guided run of the 2026-10-30 mug test converged on the same concept. Only the user's answers and deliberately different options break that. So the plan is built from their vision, not from your defaults.

## 1. Read before asking

Never ask what the project already answers. Read, in order: `DESIGN.md` or `.impeccable.md`, a `## Design Context` section in CLAUDE.md or AGENTS.md, the project handoff (its rules beat yours: ruling 12), then the existing code (tokens, fonts, components, breakpoints). Write down what you learned in 3-6 lines. In the interview, state those facts as "I read X, so I assume Y. Right?" instead of asking from zero.

## 2. The interview (full build)

The user asked for this to be thorough "even if it makes me want to quit". Depth is the point, not a cost to minimize.

**How to ask**
- One round at a time, 3-6 questions per round. Wait for the answers before the next round; later questions depend on them.
- In Claude Code use the `AskUserQuestion` tool: 2-4 concrete options per question, each with its consequence in a few words, and a preview (ASCII layout, font pair, palette) when the choice is visual. Elsewhere, numbered questions with lettered options.
- Offer concrete options with real examples, never abstract scales ("bold or subtle?"). "Like a Braun manual / like a Nike drop page / like a riso zine" beats "minimal / bold / playful".
- **Crucial questions are never decided for them**: purpose, audience, the 3 words, references and anti-references, the dial, signature moments, imagery, anything about brand assets. You may recommend; they decide. If they say "you decide", record exactly that as their answer and say what you chose.
- **Push back on vague answers.** "Modern", "clean", "premium" are not answers: ask which site or object feels that way, and what exactly about it.
- Small things (exact spacing values, easing curves, component structure) you decide yourself; don't ask about them.

**Rounds**
1. **Purpose:** what it is, what it must achieve, the one action a visitor should take, what success looks like, what exists today.
2. **Audience and context:** who, on which devices, when and where, what they already know, languages (RO/EN), accessibility needs.
3. **Feel:** 3 words for the voice; 2-3 sites, brands or physical objects that feel right and what exactly about each; anti-references (what it must never look like, including "AI-made").
4. **Intensity and signature:** confirm the dial (agent file; default 3 when the prompt is vague); what a visitor should remember tomorrow; 3-5 candidate signature moments (section 4) for them to pick, change or reject.
5. **Visual options board** (section 3). They pick, mix or reject. A rejection is useful: ask what was wrong and build a second board. After two rejected boards, ask them for references instead of guessing a third time.
6. **Content and assets:** pages and sections, real copy or placeholders, product data, imagery (photos they have, renders, code-drawn art, generated images only with approval per batch), brand assets that must be used.
7. **Constraints:** stack, existing code, hosting, performance budget, deadlines, what must not change.
8. **Playback:** write `DESIGN.md` (section 6) and ask for approval. Build nothing before they approve it.

**When no human can answer** (you are a subagent, a headless `claude -p` run, or the caller said "no questions"): do not stop. Answer each crucial question yourself from the brief, mark every one `ASSUMED` at the top of `DESIGN.md`, use dial 3 unless the prompt says otherwise, build one board-less direction, and list the assumptions first in the report so the user can overrule them.

## 3. Visual options board

Show directions, don't describe them. After round 4, build a local page `design/options.html` (or in the scratchpad when the project has no repo yet) and open it in the browser. Take a screenshot too, because the user reviews from screenshots.

**2-3 directions, each from a different source**, so they can't collapse into one idea:

| Direction | Source | How |
|---|---|---|
| A | Impeccable | Its Design Direction step (`../sources/impeccable/SKILL.md`) applied to their answers |
| B | ui-ux-pro-max data | `python3 ~/.claude/skills/ui-ux-pro-max/scripts/search.py "<product> <industry> <their 3 words>" --design-system`, plus `--domain typography` and `--domain color` searches. Treat results as raw material: its palettes and fonts still pass the audit's AI-tell check. |
| C | The taste skill that fits the brief | minimalist-ui, industrial-brutalist-ui, high-end-visual-design, design-taste-frontend-v2, gpt-taste, stitch-design-taste or apple-design (paths in section 5) |

**Each direction shows**, at real size and with real copy from their answers:
- a name and its 3 words;
- the type pair: display and body at their actual sizes;
- the palette as OKLCH swatches with measured contrast for text on each surface;
- a hero composition at 1440 px (a static HTML sketch, not a finished page);
- one signature moment, sketched or described in two lines.

The directions must differ in at least 3 of: theme (light/dark), type genre, palette hue, composition, density. If two look alike, replace one. Each direction also states which source skill shaped it.

## 4. Signature moments

A signature moment is something only this brand would have and a visitor would describe to a friend: an interaction (re-glaze the mug by picking a tile), a layout idea (products on a shelf at true scale), art direction (the product drawn, not photographed), or a motion moment (glaze pouring on load). The count follows the dial (agent file).

For each candidate write: what it is, where it lives, why only this brand, rough build cost, and its reduced-motion and mobile versions.

Once the user picks, **art-direct each chosen moment (and the hero) per viewport** in `DESIGN.md`: for phone and for desktop, what fills the screen, how much of the viewport the subject takes, where the camera or the eye goes, and what the rest of the screen does. Desktop is not the phone layout scaled up: wide screens need their own composition (a larger subject, a second layer, type that spans, a stage that uses the width). Write the frames that must look perfect (for a scroll moment: start, the key middle frames, end). Offer 3-5 in round 4; the user picks. Then carry **one concept** through the whole site: copy, layout, imagery, empty and error states. Inner pages keep the concept and get at least one moment of their own.

At dial 1-2 the "moment" can be a typographic detail or a perfect rhythm; restraint is the point there.

## 5. Skill plan: route the specialists

The core tools are general. The specifics live in specialist skills, which are **read whole, never summarized** (ruling 13). Your job here is routing: read the brief, the answers and the chosen moments, match every signal below, and write the result as the **skill plan** in `DESIGN.md`. The build reads every file in it, in full, before the phase that needs it. Skipping a routed file needs a written reason; "probably not needed" is not one.

This replaces judging "Go deeper" triggers mid-build, which failed: on a launch-site test (2026-10-30) ~8 matching specialists were skipped under time pressure, and they were exactly the ones that would have polished the desktop wow moments.

**Routing table** (`IMP` = `../sources/impeccable/reference/`)

| Signal in the brief, answers or `DESIGN.md` | Read in full | Phase |
|---|---|---|
| Any signature moment (dial 3+) | `~/.claude/skills/emil-design-eng/SKILL.md`; `~/.claude/skills/animate/SKILL.md` + the matching parts of `RECIPES.md` | Build |
| A 3D object, depth, materials, translucency, physical or spring motion, drag, swipe, sheets | `~/.claude/skills/apple-design/SKILL.md` | Plan + Build |
| Scroll storytelling: pinned, scrubbed or scroll-driven scenes | `~/.claude/skills/motion-foundations/SKILL.md`, `motion-patterns/SKILL.md`, `motion-advanced/SKILL.md` | Build |
| Premium, rich, luxury, "polished", or a dial 3+ brand page meant to impress on desktop | `~/.claude/skills/high-end-visual-design/SKILL.md` | Plan + Build |
| A named aesthetic (minimal, brutalist, editorial, etc.) | Its taste skill: `~/.claude/skills/{minimalist-ui,industrial-brutalist-ui,high-end-visual-design,design-taste-frontend-v2,stitch-design-taste,gpt-taste}/SKILL.md` | Plan |
| Choosing or pairing fonts (new project, or new display/body face) | `IMP/typography.md` | Plan |
| Building a palette, or contrast trouble | `IMP/color-and-contrast.md` | Plan |
| Every full build (layout across phone and desktop) | `IMP/spatial-design.md`, `IMP/responsive-design.md` | Build |
| Phone-first audience, touch, `svh`/safe areas, mobile keyboards | `~/.claude/skills/mobile-native/SKILL.md` | Build |
| Forms, overlays, focus management, loading | `IMP/interaction-design.md` | Build |
| Motion timing and reduced-motion details beyond the motion tool | `IMP/motion-design.md` | Build |
| Copy-heavy page, or new marketing copy | `IMP/ux-writing.md`; `~/.claude/skills/humanizer/SKILL.md` for long copy | Build |
| Data-driven UI (lists, prices, names, counts, user content) | `~/.claude/skills/break-ui/SKILL.md` + `CATALOG.md` | Audit |
| A product screen with content states | `~/.claude/skills/frontend-design-direction/SKILL.md` | Plan |
| Components, state, data loading in a framework | `~/.claude/skills/frontend-ui-engineering/SKILL.md` | Build |
| 3D, video, heavy images, or a performance budget | `~/.claude/skills/performance-optimization/SKILL.md` | Build |
| Redesigning an existing product | `~/.claude/skills/redesign-existing-projects/SKILL.md` | Plan |
| Comparing layouts in code before committing | `~/.claude/skills/prototype-throwaway/SKILL.md` | Plan |
| Concept images or generated assets (paid: ask per batch) | `~/.claude/skills/imagegen-frontend-web/SKILL.md`, `~/.claude/skills/image-to-code/SKILL.md`; any paid generator per project rules | Plan |
| Every full build: the critique and polish pass | `~/.claude/skills/gstack-design-review/SKILL.md` (checklist), `~/.claude/skills/make-interfaces-feel-better/SKILL.md` | Audit |
| Motion code to review (any signature moment that moves) | `~/.claude/skills/review-animations/SKILL.md` | Audit |
| Font and palette options for the board | ui-ux-pro-max (`search.py`, section 3) | Plan |

The plan also lists every board source used (section 3). Specialists supply options, methods and checks; the user's answers, Impeccable and the rulings win any conflict (ruling 5: no mandatory tech).

## 6. `DESIGN.md`

The project's design memory. Every later feature and tweak reads it first. Keep it to what a builder needs.

```markdown
# DESIGN.md: <project>

## Intent
- Purpose, the one action, success:
- Audience and context (devices, languages):
- 3 words:
- Dial: <1-5> (product surfaces: <1-2>)
- References (what exactly about each) / anti-references:
- ASSUMED: <only when no human answered; one line each>

## Direction
Chosen board direction (and what was mixed in), the concept carried through the site, theme and why.

## Signature moments
1. <what, where, why only this brand>
   - Phone: <composition, subject size, camera, frames that must be perfect>
   - Desktop: <its own composition, not the phone scaled up>
   - Reduced motion: <the still version>

## Tokens
Type (families, scale), color (OKLCH, semantic names, contrast), spacing, radius, shadow, motion (curves, durations).

## Components and patterns
What exists, what to reuse, what is banned on this project.

## Skill plan
| File | Why (signal) | Phase |
|---|---|---|
| <path> | <signal from the routing table> | Plan / Build / Audit |
Not routed on purpose: <skill: reason>.

## Decisions log
- YYYY-MM-DD: decision, by whom, why.
```

## 7. Feature level

Read `DESIGN.md`. If it doesn't exist, ask whether to run a short full-build interview first (rounds 1, 3, 4 and playback). Otherwise ask 2-5 questions about the feature only: where it lives, what it must do, its states and data, any deviation from `DESIGN.md`, and what "done" means. Write a 5-line brief (what, primary action, states, interaction, done criteria), route the feature's signals through the table in section 5 into the skill plan, and append the decision to the log.

## Done when

- Full build: every round ran (or its answers are marked `ASSUMED`), the user saw a board and chose, `DESIGN.md` is approved, each signature moment is art-directed for phone and desktop, and the skill plan lists every routed file with its signal and phase.
- Feature: the questions were answered, the brief is written, `DESIGN.md` is updated.
