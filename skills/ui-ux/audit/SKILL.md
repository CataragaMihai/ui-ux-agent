---
name: ui-ux-audit
description: Check a UI before calling it done - does it look AI-made (and what to do instead), does it fit the brief and the user's answers, are the wow moments fully polished on phone and desktop, does it work rendered in a browser on phone, tablet and desktop, with worst-case data, an accessibility pass and (on full builds) an independent critique. Use after building, when reviewing another agent's UI, or when hunting UI bugs. Part of the shared UI/UX agent.
---

# Audit

Compressed from browser-qa, break-ui (+ CATALOG), make-interfaces-feel-better, emil-design-eng, design-system, gstack-design-review, web-design-guidelines and Impeccable's critique and slop checks. The rulings in the [agent file](../AGENT.md) override anything here.

**Depth follows the level** (agent file): a full build runs everything below; a feature runs A and B on the feature only, the wow gate if the feature is a signature moment, the smoke pass at mobile and desktop, and keyboard if it is interactive; a tweak gets a look at the changed spot.

**Passing is not the same as looking good** (ruling 10). The checks below catch defects; they don't catch a page that is correct but thin. Look at every screenshot as a designer first, then run the checks.

**Fix loop:** after a full-build audit, fix what you found and run the affected checks again, at most twice. Whatever remains goes in the report as open findings; don't loop forever.

## A. AI-tell audit

Look at the rendered screenshots and ask: if someone said "AI made this", would they believe it at once? Then find out why, with this table. Each hit is a finding with its "do instead". Change the structure, don't restyle the tell.

| Tell | Do instead |
|---|---|
| Reflex fonts: Inter, Roboto, Arial, Open Sans, DM Sans/Serif, Outfit, Plus Jakarta Sans, Instrument Sans/Serif, IBM Plex, Space Grotesk/Mono, Syne, Fraunces, Newsreader, Lora, Crimson, Playfair Display, Cormorant, Young Serif | A face found by Impeccable's procedure (brand as a physical object, catalog browse); brand fonts and the brief win (ruling 3) |
| The AI palette: purple or indigo everything, purple-to-blue gradients, cyan or neon on dark, glowing borders, dark-with-glow by default | A palette from this brand's world, tinted neutrals, one rare accent (rules, section 13) |
| Side-stripe borders on cards, alerts or list items (also as `box-shadow: inset`) | A full border, a background tint, a leading number or icon, or nothing |
| Gradient text | One solid color; emphasis through weight or size |
| Cards everywhere, cards in cards, identical icon + heading + text grids | Group with space and type; let content set the structure |
| Hero metric (big number, small label, gradient accent) | The number in context: a sentence, a comparison, a labeled trend |
| Big rounded-square icons above every heading | Drop them, or small inline icons where they aid recognition |
| `rounded-2xl` on everything, heavy layered shadows | Radius and depth from the rules scale; shadow only where things float |
| Decorative glass, blobs, sparkles, aurora gradients, stock-like atmosphere | Remove, or real assets that carry the subject |
| Generic hero: centered text on a gradient, vague slogan, two buttons | Show the product or the job; a headline only this brand could say |
| The template page: hero, logo strip, 3 features, testimonials, pricing, FAQ, CTA, each centered | A structure that follows this brand's story and the signature moments |
| Everything centered and symmetric | Left alignment, asymmetry, a deliberate grid break (at the dial) |
| AI copy: "Elevate", "Seamless", "Unlock", "Revolutionize", "Crafted for", rule-of-three slogans, em-dash pairs | Plain, specific words from the brand's world (`~/.claude/skills/humanizer/SKILL.md` for long copy) |
| Same section rhythm repeated (heading, paragraph, grid) down the page | Vary scale, density and layout between sections |
| Lorem ipsum, "Jane Doe", round fake numbers | Realistic copy and data |
| A strong hero followed by generic sections | Carry the concept into every section and the second page |

Then the **convergence check**: does this look like the last site you built, or like what any model would make from this prompt (the mug test: shelf, drip glaze, oxblood)? If yes, it is a finding even when no single tell appears.

## B. Prompt-fit audit

Check the build against `DESIGN.md` and the user's interview answers, one line each, pass or fail with evidence:
- the purpose and the one action are obvious within 3 seconds of the first viewport;
- it feels like their **3 words** (name the elements that carry each word);
- it sits at the agreed **dial**: not tamer, not louder (composition, type scale, motion budget);
- their **references** show up in what they said they liked about them, and nothing looks like their **anti-references**;
- every **signature moment** they picked is built, works on mobile and has its reduced-motion version;
- their content, assets and constraints were respected, and project rules held (ruling 12);
- `ASSUMED` answers, if any, are listed for them to confirm.

- every file in the skill plan was read, and the ledger shows what each one changed.

A failure here is severity **Ugly** or worse, even if everything works.

**This file is the summary; the sources hold the method.** When a row in "Go deeper" matches the task, reading that file is required. For section 2, open `break-ui/CATALOG.md` whenever you build worst-case data. List every file you read in your report.

**Rule zero:** source code that looks right proves nothing. Review the rendered UI in a browser (Claude in Chrome, Playwright, or a DevTools connection). If no browser is available, say the review is incomplete and mark what was inferred from code.

**Safety:** read-only by default. Never run a mutating journey (payment, delete, mass update) against production; use staging and test credentials, and redact credentials, tokens and personal data from saved screenshots.

## 1. Smoke pass

1. Load each changed page. Record console errors and failed requests (4xx, 5xx). Ignore and list known third-party noise (analytics, extensions).
2. Screenshot at 375, 768 and 1440 px, and **look at each one**. Full-page screenshots can distort charts; check charts in a normal viewport.
3. Run the primary journey end to end like the user would, with real data. Then again after switching item, language or theme: state must reset.
   **Use real pointer events** (a mouse click or tap at the element's coordinates), not only `element.click()` or keyboard: a scripted click skips hit-testing. In one test a scaled label covered an invisible radio mid-press, so mouse clicks failed while `click()` and the keyboard passed.
4. Click every navigation link. Submit each form once with valid data (success state) and once with invalid data (error state).
5. Where measurable: LCP < 2.5 s, CLS < 0.1, INP < 200 ms.
6. **Real engines.** Check Chrome and Safari (WebKit). Playwright's headless WebKit flattens CSS 3D (`preserve-3d`) entirely, so it is not evidence for 3D or scroll scenes: use real Safari or an iPhone on the local network, or list the moment as untested in Safari.

## 2. Worst-case data

**Depth follows the level and the surface.** Product UI, data-heavy components and QA requests get this whole section. On brand pages, test only the data-driven parts (product names, prices, counts, cart, forms) with a few catalog values, and spend the time on the design critique instead.

Demo data is chosen, usually without noticing, to make the design look good. Undo that choice field by field.

**Rules**
- **Plausible or schema-backed, never random.** Each value is something a real user produces, or the actual limit from the validation schema, database column or API type. "aaaa…" × 5,000 proves nothing. No limit found is itself a finding ("unbounded").
- **Change the data, not the component.** The worst case enters through the same boundary the demo data does (fixture, mock, props, API stub). Never edit markup or CSS to cause a break.
- **Map the surface first**: list every rendered value with its source, type, limit and whether it's optional. Include the forgotten ones: counts in headers, relative timestamps, badge and status text, button labels from data, tooltips, avatars, and the list's length.
- **Spread failures across rows** (row 1 the long name, row 2 the long email, row 3 the one-letter name), as real data does. The first rows matter most because they're on screen.

**Values** (full catalog: `break-ui/CATALOG.md`)
- **People:** "Aleksandra Wiśniewska-Kowalczyk", "Jo", a three-part name with a suffix, an emoji-first name, no avatar.
- **Identifiers:** `bartholomew.fitzgerald@northwind-industries-holdings.example.com`, long URLs, hashes, file names that differ only at the end.
- **Copy from data:** translated labels (Romanian runs longer than English), diacritics, very long titles, missing optional fields.
- **Numbers:** 0, 1 (pluralization), 1,284, huge values, negatives, decimals, `null`.
- **Collections:** empty, one item, the realistic maximum (1,000+ if unpaginated).
- **Time:** just now, years ago, future dates, time zones.
- **States:** loading, error, slow network, every success and failure verdict.

**Where to look**
- At the component's real container width (a sidebar is not a full page), then at 320 px and at the widest layout.
- At 200% browser zoom (text grows, boxes don't).
- In dark mode and with `dir="rtl"` if the product supports them.

**Failure signatures** (what you see, its usual cause, the fix)

| What you see | Cause | Fix |
|---|---|---|
| Avatar or icon squished into an oval | Flex child shrinking | `flex-shrink: 0` on fixed-size boxes |
| Text overflows instead of wrapping or truncating | Flex/grid child has `min-width: auto` | `min-width: 0` (`minmax(0, 1fr)` in grid) |
| Email or URL runs past the edge | No break opportunities | `overflow-wrap: anywhere` |
| Trailing action pushed off-screen | Middle content took the space | `min-width: 0` on the middle, `flex-shrink: 0` on the action |
| Badge wraps onto two lines | Badge allowed to shrink | `white-space: nowrap; flex-shrink: 0`, decide what yields |
| Avatar adrift beside a 3-line name | `align-items: center` on rows that can wrap | `align-items: flex-start` |
| Last row cut mid-glyph at a hard edge | Fixed height, no scroll affordance | Visible scrollbar or fade mask |
| Wrong or broken initials | `name[0]`-style code | `Intl.Segmenter`, first + last word, icon fallback |
| Orphaned "—" or blank line | Placeholder for a missing optional field | Omit the line or reserve its height on purpose |
| "1 members", "0 member" | Hard-coded plural | `Intl.PluralRules` |
| Numbers jitter or columns misalign | Proportional figures | `tabular-nums` |
| `1284`, `NaN`, `undefined`, long floats | Raw number rendered | `Intl.NumberFormat`, guard null |
| Translated button label overflows | Fixed-width button | Content width with `min-width` |
| Diacritics clipped top or bottom | Tight line-height + `overflow: hidden` | Looser line-height, no clipping |
| Broken-image icon | No `onError` fallback | Fallback to initials or a placeholder |
| Truncated text with no way to read it | Ellipsis only | `title` or tooltip, plus the full value elsewhere |
| 1,000 rows stutter | Every row rendered | Virtualize or paginate |
| Raw `<b>`, `&amp;`, `**text**` | Wrong escaping layer | Escape once at render |

**Wrap, truncate or clamp**, decided per field:
- **Wrap** identifying text (names, titles in a detail view). Two lines is fine; four means the column is too narrow.
- **Truncate at the end** secondary metadata (role, description, preview), always with a way to read it in full.
- **Truncate in the middle** when items differ at the end (file names, emails on a shared domain, paths, hashes).
- **Clamp** multi-line previews in cards so heights stay predictable.
- **Never truncate** numbers, amounts, dates or anything compared.

## 3. Design critique

- **Hierarchy:** is the primary action or information obvious within 3 seconds? Is anything competing with it? Does the first viewport show the product, not a generic hero?
- **Consistency:** spacing, radius, type and color come from tokens; similar things look alike; one motion vocabulary.
- **Direction:** does it match the brief or `DESIGN.md`? AI slop test passed? Section A clean?
- **Memorability (dial 3+):** are the 2-3 signature moments there, on every page, and built well? Would a visitor remember this site tomorrow and describe it? If it is correct but safe and generic, that is a finding (severity Ugly), with a concrete proposal to push it further.
- **Polish:** concentric radii, optical alignment of icons, `text-wrap: balance` on headings, tabular numbers, neutral image outlines, shadows only where things float, hit areas of 40-44 px, no `transition: all`.
- **Content:** no redundant copy; labels name actions; errors say what to do; empty states teach; both languages present in bilingual products.
- **Claims are checkable:** when the UI reports a verdict or computed result (success, score, "cracked") and ground truth exists anywhere (a reveal, a known input, a reference value), the user can compare the two. A failure says why it failed. (Added after a pilot build missed this.)
- **Motion:** purposeful, under 300 ms, interruptible, input never locked, exits match entrances, reduced-motion variant present.
- **States:** every applicable state from rules section 3 was actually seen, including partial and permission.
- **Every element earns its place** (ruling 9).

For a fuller audit, score these 10 dimensions 0-10 with an example and a `file:line` fix for each: color consistency, type hierarchy, spacing rhythm, component consistency, responsive behavior, dark mode, animation, accessibility, information density, polish.

## 4. Accessibility pass

- Keyboard only: Tab through the whole journey. Focus is always visible and never hidden under sticky elements, the order is logical, Escape closes overlays, focus returns to the trigger.
- Contrast: measure body text, small or faint text, placeholder text, and text on images or colors.
- Names: inputs, icon buttons and charts have accessible names or text alternatives. Landmarks and heading order make sense.
- Reflow at 400% zoom (320 CSS px). Targets at least 24×24 px. Dragging has an alternative.
- An automated scan (axe or similar) if available. It covers only ~30-40% of WCAG: necessary, not sufficient. Never report "accessible" from a scan alone.

## 5. Visual baseline

When the project has committed baseline screenshots, compare at the same viewports and flag shifts over ~5px, missing elements and new overflow. No baseline means the visual check is **INCONCLUSIVE**, never a silent pass.

## 6. Wow-moment gate

For the hero and every signature moment, at phone (375) and desktop (1440), plus tablet (768) when the layout changes there. A moment that fails the gate is severity **Ugly**, whatever else passes. When the site bets its identity on the moment, this gate gets the audit's time first.

1. **Art direction followed.** Compare against the per-viewport art direction in `DESIGN.md`. Desktop has its own composition, not the phone layout scaled up.
2. **Frame-by-frame scrub.** Scroll moments: screenshot at least 8 progress points (0, .1, .2 … 1) per viewport, plus the frames `DESIGN.md` names as must-be-perfect. Time-based motion: play at 4x slower or step frame by frame. Look at every frame for: elements clipping through each other, objects cut off by the viewport, dead frames where nothing reads, text that is unreadable mid-motion, back faces or mirrored text showing, jumps between stages.
3. **Presence.** On desktop the subject commands the viewport. Large empty regions around a small subject are under-built unless `DESIGN.md` says why the space is there. Measure it: the subject's share of the viewport, and what the rest of the screen is doing.
4. **Finish.** Depth, material and light are believable (apple-design); polish details hold (emil-design-eng, make-interfaces-feel-better): contact shadows, edges, easing that settles, no flat placeholder shapes standing in for objects.
5. **Screenshot test.** For each viewport: would the user screenshot this frame and send it to a friend? Answer yes or no with the reason. "No" is a finding with a concrete proposal.
6. **Reduced motion and input.** The still version is composed, not a broken frame. Input stays live during the moment.

Record the gate as a table: moment, viewport, frames checked, presence, screenshot test, findings.

## 7. Independent critique (full build)

The builder grades its own work too kindly. After the first self-audit, a reviewer that did not build the page critiques it.

- **Claude Code:** spawn the `ui-ux` subagent, read-only. Give it: the screenshots at 375 and 1440 (and the wow-gate frames), `DESIGN.md`, the user's interview answers, and the instruction to read `~/.claude/skills/gstack-design-review/SKILL.md` (checklist), the review checklist in `~/.claude/skills/emil-design-eng/SKILL.md`, `~/.claude/skills/make-interfaces-feel-better/SKILL.md` and Impeccable's AI slop test. It returns the findings table (section 8 format), judged from screenshots before code.
- **Other coding agents:** a separate session with the same inputs if one is available; otherwise a cold critique from the screenshots only, done before re-reading your own code, and labeled "self-critique (no independent reviewer)" in the report.
- Every finding gets an answer in the report: fixed (with evidence) or declined (with a reason). The builder may not drop a finding silently.
- Cost: one extra agent run per full build. Not used for features or tweaks unless the user asks.

## 8. Report

**Header:** the level, the dial, sections A and B results (pass or the findings), the wow-gate table (section 6), the critique findings and their answers (section 7), and the **skill ledger** in the agent file's format: every file read, why, phase, and one concrete thing it changed (or skipped, with a reason). A report without the ledger and the findings table is not finished.

One table, worst first:

| # | Severity | Where | What happens | Evidence | Fix |
|---|---|---|---|---|---|

- **Broken:** unreadable, unreachable, wrong data, crash.
- **Ugly:** readable but visibly wrong.
- **Fragile:** fine now; one realistic change breaks it (no limit, no fallback).
- **Polish:** detail-level improvement.

Evidence is a screenshot path, a console line, or a measured value (contrast ratio, px, ms). Fix names `file:line` or the property to change. For polish and motion findings, use a Before / After / Why table:

| Before | After | Why |
|---|---|---|
| `transition: all 300ms` | `transition: transform 200ms var(--ease-out)` | Name properties; under 300 ms |

Then:
- **Decisions for the user:** issues with more than one right answer, one line each with a recommendation.
- **Held up:** what was tested and passed.
- **Not tested:** what couldn't be checked, and why.

**Verdict:** SHIP, SHIP WITH FIXES, DO NOT SHIP, or INCONCLUSIVE (when the rendered check couldn't run).

Report before fixing when the fix is a design decision or belongs to another agent's files. In shared projects, log findings for the owner instead of editing their files. After fixing, run the affected checks again, including the original demo data so the fix didn't regress it.

## Done when

All sections that apply ran on the rendered UI, the wow gate passed or its failures are open findings, the independent critique ran (full build) and each finding is answered, every finding has evidence, the skill ledger is complete, and the verdict is stated.

## Go deeper (required when the trigger matches)

Audit-phase files are normally routed by the skill plan (plan, section 5). This table is the fallback for needs found during the audit; add any file you read here to the ledger.


| When | Read before reviewing |
|---|---|
| Building worst-case data, or the user asks to stress-test or break a UI | `~/.claude/skills/break-ui/CATALOG.md` (whenever section 2 runs), `~/.claude/skills/break-ui/SKILL.md` (full method with a dev data toggle) |
| A full QA pass on a deployed or staging site | `~/.claude/skills/browser-qa/SKILL.md` |
| A deep visual critique (hierarchy, typography, navigation) | `~/.claude/skills/gstack-design-review/SKILL.md` (use its checklist; skip its runtime) |
| Checking against the Vercel web interface guidelines | `~/.claude/skills/web-design-guidelines/SKILL.md` |
| A polish pass with before/after recommendations | `~/.claude/skills/make-interfaces-feel-better/SKILL.md`, `~/.claude/skills/emil-design-eng/SKILL.md` (review checklist) |
| Reviewing animation or motion code | `~/.claude/skills/review-animations/SKILL.md` |
| A 10-dimension audit or AI-slop check of a whole product | `~/.claude/skills/design-system/SKILL.md` |
| Driving the browser from Claude | `~/.claude/skills/playwright-cli/SKILL.md` |
