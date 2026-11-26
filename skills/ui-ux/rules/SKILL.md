---
name: ui-ux-rules
description: The strict, numeric spec a professional UI follows - spacing, padding, radius, type scale, color, layout, every state, forms, overlays, responsive, i18n, WCAG 2.2 AA accessibility and UX writing. Use whenever writing or changing UI code, at every level (full build, feature, tweak). Part of the shared UI/UX agent.
---

# Rules

Compressed from frontend-ui-engineering, accessibility, frontend-a11y, design-system, make-interfaces-feel-better, break-ui, Impeccable and its references, and Apple's typography talks. The rulings in the [agent file](../AGENT.md) override anything here.

**Design decides the look; Rules makes it precise.** The project's `DESIGN.md` tokens come first. When a project has none, use the numbers below. Off-scale values are defects, not taste.

**This file is the summary; the sources hold the method.** When a row in "Go deeper" matches the task, reading that file is required. List every file you read in your report.

## 0. The numbers

| What | Rule |
|---|---|
| Spacing | 4-pt scale with semantic names (`--space-xs` ... `--space-3xl`): 4, 8, 12, 16, 24, 32, 48, 64, 96, 128. Never off-scale (13px, 2.3rem). |
| Gaps | Inside a control (icon to label) 8. Related controls 8-12. Label to field 6-8. Field to field 16-24. Between groups 24-32. Section to section: product 48-64, expressive 96-160 (fluid `clamp()`). |
| Padding | Buttons 10-12 × 16-24 px (height 36-40 desktop, 44-48 touch). Inputs match the button height in the same row. Cards: product 16-24, expressive 24-48. Page gutters: 16-20 mobile, 24-32 tablet, 32-80 desktop. |
| Radius | One scale per project, e.g. 2, 4, 8, 12, 16, 24, full. Buttons and inputs share one radius. Nested: outer = inner + padding. Sharp (0-2) and pill shapes mix only on purpose. Radius follows the 3 words: sharp reads precise, large reads soft. |
| Type scale | Product: 5 or fewer sizes, ratio at least 1.2, fixed `rem`. Expressive: ratio 1.25-1.6, fluid `clamp()` on display sizes; display can be 4-10× body. Body 16-18 px (15 in dense product UI), never under 12 px for anything readable. |
| Leading | Display 1.0-1.15, headings 1.15-1.3, body 1.5-1.65. Light text on dark: +0.05-0.1. |
| Tracking | Display -0.01 to -0.03em, body 0, small caps and labels +0.04 to +0.08em. Never one value for all sizes. |
| Line length | Body 60-75ch; captions and short notes 30-45ch. |
| Contrast | 4.5:1 body text, 3:1 large text (24 px+, or 18.7 px bold), icons, borders and focus rings. Measured, never guessed. |
| Targets | At least 24×24 px (WCAG 2.5.8); 44×44 px on touch. |
| Borders and focus | Hairlines 1 px. Focus ring 2-3 px, offset 2 px, 3:1 against its surroundings. |
| Shadows | At most 3 elevation levels, only on things that float. |
| Icons | 16, 20 or 24 px, one stroke width per set (1.5 or 2). |
| Motion | Durations and curves come from the motion tool's tables: UI under 300 ms, `transition-property` named, never `ease-in` on UI. |
| Z-index | Tokens: dropdown 100, sticky 200, backdrop 300, modal 400, toast 500, tooltip 600. |
| Breakpoints | Where the content breaks; always check 320, 375, 768, 1024, 1440. |

## 1. Use what exists

- Read the project's components, tokens (CSS variables, theme files), i18n setup and routing before writing. Reuse them the way the surrounding code does. A parallel system is a defect.
- No raw values: colors, spacing, radius, durations, font sizes and z-indexes come from tokens. If one is missing, add a token instead of hard-coding it.
- No new dependency for a flourish.
- Colocate a component's files (component, test, story, hook, types) the way the project already does.

## 2. Components

- One job per component. Composition over configuration: `<Card><CardHeader/>…</Card>` instead of a `<Card title headerVariant bodyPadding content>` prop pile.
- Separate data fetching from presentation. The container handles loading, error and empty; the view renders data.
- Simplest state that works: local, then lifted (2-3 siblings), then context (theme, locale, auth: read-heavy), then URL (filters, pagination, anything shareable), then server state (React Query, SWR) for remote data, then a store. Don't drill props more than 3 levels.
- **Reset per-item state when the item changes** (a revealed key must not leak to the next message). Key the component by item id when in doubt.

## 3. Every state, on purpose

For each screen or component, decide the trigger, what it shows, and the safe next action:

| State | Must show |
|---|---|
| Loading | Stable layout (a skeleton with `aria-busy="true"`, not a jumping spinner), real progress when known, cancel where possible |
| Empty | Why it is empty and the next useful action (`role="status"` on the message) |
| Error | What failed in plain words, and a recovery path (retry, edit, contact) |
| Partial | The available data, with the missing part clearly marked |
| Success | Confirmation and the next step, or undo |
| Permission | The access boundary and a safe way to request access or go back |
| Long or extreme content | Wraps or truncates by rule (audit, section 2), never overflows |

Mark a state "not applicable" only with a reason. A state you couldn't reach in testing is **untested**, not "not applicable".

**Interactive elements have 8 states**: default, hover, focus-visible, active (pressed), disabled, loading, error, success. The common miss is hover without focus: keyboard users never see hover.

## 4. Forms

- **Visible `<label>` for every field.** Placeholders are hints, never labels; they vanish on input.
- **Validate on blur**, not on every keystroke (exception: password strength). Re-validate on input once a field has shown an error, so the error clears as soon as it's fixed.
- Errors sit next to the field, are linked with `aria-describedby`, say how to fix it (WCAG 3.3.3), and don't rely on a red border alone.
- Right `type`, `inputmode` and `autocomplete` attributes, so mobile keyboards and autofill work.
- Don't ask for the same information twice in a flow (3.3.7 Redundant Entry).
- Disabled submit buttons hide the reason; prefer an enabled button that explains what's missing.
- Destructive actions: undo is better than a confirmation dialog, which people click through. Confirm only what is truly irreversible, naming the consequence.

## 5. Overlays and layering

- **Modals**: native `<dialog>` with `showModal()`, or a primitive that does the same: focus moves in, is trapped, Escape closes, focus returns to the trigger, the background is `inert`.
- **Popovers and menus**: the Popover API (`popover` attribute) for light-dismiss and top-layer stacking; CSS anchor positioning where supported, otherwise a positioning library or a portal (`createPortal`, `<Teleport>`). Close returns focus to the trigger.
- `position: absolute` inside `overflow: hidden` clips dropdowns: use the top layer, a portal or `position: fixed`.
- **Semantic z-index scale** as tokens, never `z-index: 9999`: dropdown 100, sticky 200, backdrop 300, modal 400, toast 500, tooltip 600.

## 6. Responsive

- Mobile first, then expand; breakpoints come from where the content breaks. Check 320, 375, 768, 1024 and 1440 px.
- **Art-direct, don't scale.** The hero and every signature moment get their own composition on desktop: a larger subject, a second layer, type that spans the width. A phone layout scaled up to 1440 leaves a small subject in an empty screen (observed in testing, 2026-10-31).
- **Adapt, don't amputate**: never hide critical functions on mobile. Navigation: drawer on mobile, compact bar on tablet, full labels on desktop. Wide tables: become cards or scroll horizontally inside their own container.
- Detect input with `(hover: hover)` and `(pointer: fine/coarse)`, not screen width: touch laptops and tablets with keyboards exist.
- Container queries for components; `repeat(auto-fit, minmax(…, 1fr))` for card grids.
- **Stable dimensions**: toolbars, grids, tiles, counters and fixed-format controls must not shift when a label changes or a hover state appears. Reserve space for things that load (images with `aspect-ratio`, numbers with tabular figures).
- **Flex and grid text**: `min-width: 0` on the text column (`minmax(0, 1fr)` in grid); `flex-shrink: 0` on avatars, icons, badges and trailing actions; `overflow-wrap: anywhere` on emails, URLs and hashes. Buttons size to their content with a `min-width`, never a fixed `width`.
- Safe areas: `viewport-fit=cover` plus `env(safe-area-inset-*)` padding for content near screen edges.
- Responsive images: `srcset` with `w` descriptors plus `sizes`; `<picture>` only for art direction.
- Text reflows at 400% zoom (320 CSS px wide) without horizontal scrolling or lost function.

## 7. Accessibility (WCAG 2.2 AA), every time

- **Semantics:** native elements first (`button`, `a`, `label`, `dialog`, `table`, `nav`, `main`). A `div` with `onClick` is a bug. If a custom control is unavoidable, it needs a role, `tabIndex={0}`, Enter and Space handling, and the right name, role and value.
- **Headings and landmarks:** one `h1`, no skipped levels, heading styles only on headings; `header`, `nav`, `main`, `footer` landmarks; a skip link on pages with long navigation.
- **Names:** every input has a label; icon-only buttons have `aria-label`; decorative icons `aria-hidden="true"`; alt text describes meaning, never "image of".
- **Keyboard:** everything works with Tab, Enter, Space, Escape and arrow keys where expected (roving `tabindex` in menus, tabs, grids). Focus order follows visual order.
- **Focus ring:** `:focus-visible`, 2-3px, at least 3:1 against what's around it, offset outside the element, consistent everywhere. Never `outline: none` without a replacement. Sticky headers must not cover the focused element (2.4.11).
- **Contrast:** 4.5:1 body text, 3:1 large text, icons and control borders. Measure it.
- **Not color alone:** pair color with text, an icon or a pattern (verdict badges, chart series, field errors).
- **Targets:** at least 24×24 px (2.5.8), aim for 40-44 px on touch. Grow the hit area with a pseudo-element when the icon is smaller; expanded hit areas must not overlap.
- **Dragging** has a single-pointer alternative (buttons, a menu) (2.5.7).
- **Live updates:** progress and results that change without a page load go in an `aria-live="polite"` region.
- **Motion and transparency:** respect `prefers-reduced-motion`, `prefers-reduced-transparency` and `prefers-contrast` (motion, section 12).
- **Language:** `lang` on `<html>`, updated when the UI language switches.
- Native apps: SwiftUI `.accessibilityLabel/.accessibilityHint/.accessibilityAddTraits`, Compose `contentDescription` and `semantics`; targets 44×44 pt.

## 8. Text, numbers and languages

- Format with `Intl`: `NumberFormat` (locale separators, currency), `PluralRules` ("1 run", "2 runs", Romanian's 3 forms), `DateTimeFormat` and `RelativeTimeFormat`. Never render raw floats, `NaN` or `undefined`; guard `null`.
- Initials from grapheme clusters (`Intl.Segmenter`), first + last word, with an icon fallback; never `name[0]`.
- Romanian and other languages run ~30% longer than English: size labels and buttons from content. Leave line-height room for diacritics (ș ț ă î â) and tall scripts; don't clip text boxes with tight line-height plus `overflow: hidden`.
- RTL-ready where relevant: logical properties (`margin-inline-start`, `padding-inline`) instead of left/right.
- Escape user content once, at render. Never `dangerouslySetInnerHTML` with user data.
- Images need an `onError` fallback and `object-fit: cover` when the aspect ratio varies.

## 9. Charts and data

- Every chart has a text alternative: a table, a summary or labeled values.
- Axis labels are never hidden by auto-thinning. Set the interval or rotate labels so every category shows.
- Log scales are labeled as log scales. Numbers use the locale's formatting and tabular figures. Series are distinguishable without color (labels, markers, patterns).
- Lists that can reach 1,000+ rows are paginated or virtualized; decide which.

## 10. Polish defaults

- **Concentric radius**: outer radius = inner radius + padding for nested rounded surfaces. With large padding, treat them as separate surfaces.
- **Optical alignment**: play icons, arrows and asymmetric glyphs need a small offset to look centered. Fix the SVG if possible.
- **Borders vs shadows**: borders separate and mark focus; layered, transparent shadows only where something floats (dropdown, popover, raised card).
- `text-wrap: balance` on headings and short titles, `text-wrap: pretty` on short body text and captions; neither on long prose or code.
- Images get a subtle neutral inset outline so edges don't blur into the surface: `outline: 1px solid rgb(0 0 0 / .1); outline-offset: -1px` (white at 10% in dark mode). Never brand-tinted.
- On macOS-targeted UIs, `-webkit-font-smoothing: antialiased` at the root if the project doesn't set it.
- `transition-property` lists exactly what changes (see motion).

## 11. Performance basics

- Lazy-load heavy, below-the-fold or optional parts (charts, 3D, media, editors).
- `font-display: swap` with metric-matched fallbacks (`size-adjust`) to avoid layout shift.
- Targets: LCP < 2.5 s, CLS < 0.1, INP < 200 ms.
- Don't animate layout properties (motion, section 3).

## 12. Typography

- Build hierarchy from size, weight and leading together. Emphasize with weight before size.
- `font-optical-sizing: auto` when the font supports it. All-caps only for short labels. `text-wrap: balance` on headings.
- Tabular figures (`font-variant-numeric: tabular-nums`) for anything that updates or is compared.
- Spacing in `rem`/`em` so the layout survives the user's text-size setting.
- **Choosing fonts is a Design decision**: follow Impeccable's font procedure (`../sources/impeccable/SKILL.md`, Typography; detail in `reference/typography.md`). The audit (section A) rejects reflex fonts. The project's brand fonts and the brief win (ruling 3). In dense product UI, `system-ui` is legitimate when the brief values a native feel.

## 13. Color

- **OKLCH**, not HSL: equal lightness steps look equal. Lower chroma toward very light and very dark tones (a tint at ~85% lightness wants ~0.08 chroma, not the base's ~0.15).
- **Tint neutrals** toward the brand's hue (chroma 0.005-0.01).
- **60-30-10 by visual weight**: ~60% surface, ~30% secondary text and borders, ~10% accent.
- No pure `#000` or `#fff`. Never gray text on a colored background: use a shade of that background.
- Semantic tokens (`--text-primary`, `--surface`, `--border-default`) with `oklch()`, `color-mix()`, `light-dark()`; never raw hex in components.
- **Theme follows context** (ruling 6): who uses it, when and where. Defaulting to light "to be safe" and to dark "to look cool" are the same reflex.

## 14. Layout and space

- `gap` for siblings, not margins.
- **Rhythm from varied spacing**: tight groups, generous separations; extra space above a heading raises its rank. Equal generous padding everywhere flattens hierarchy.
- Container queries for components, viewport queries for page layout. Card grids: `repeat(auto-fit, minmax(280px, 1fr))`.
- **The first viewport shows the product** (the tool, the object, the job), not a generic hero.
- One primary action per view; the rest are secondary, ghost or text buttons.
- Progressive disclosure: basic options first, advanced behind an expander.
- Composition at the dial (agent file): strict grid at 1-2, grid breaks and asymmetry at 3, scale contrast, overlap and full-bleed at 4-5.

## 15. UX writing

- Every word earns its place. Don't restate the heading in an intro, don't describe what the controls show.
- **Labels name the action** (verb + object): "Run analysis", "Save draft", not "Submit" or "OK".
- **Errors** say what happened and what to do: "Key must be 26 letters. You entered 24."
- **Empty states teach** the next step. **Confirmations** name the consequence: "Delete 3 runs? This can't be undone."
- Multilingual products get every string in every language, primary language first.

## Done when

Every state in section 3 exists or is marked "not applicable" with a reason, interactive elements have all 8 states, the section 7 checklist passes on the rendered UI (keyboard pass included), text and numbers go through section 8, the section 0 numbers hold, and the audit has run.

## Go deeper (required when the trigger matches)

The skill plan (plan, section 5) routes these from the brief before the build starts. This table is the fallback for needs found mid-build; add any file you read to the skill plan and the ledger.


| When | Read before building |
|---|---|
| Structuring components, state, data loading, optimistic updates | `~/.claude/skills/frontend-ui-engineering/SKILL.md` |
| Forms, focus management, overlays, keyboard patterns | `../sources/impeccable/reference/interaction-design.md` |
| Building a custom widget (combobox, tabs, tree, grid) or live regions | `~/.claude/skills/frontend-a11y/SKILL.md` and the WAI-ARIA Authoring Practices pattern for it |
| A WCAG question, or iOS/Android accessibility | `~/.claude/skills/accessibility/SKILL.md` |
| Creating or auditing tokens, a 10-dimension visual audit | `~/.claude/skills/design-system/SKILL.md` |
| Fluid layouts, container queries, responsive images, safe areas | `../sources/impeccable/reference/responsive-design.md` |
| Mobile web behavior (100vh, input zoom, tap highlight, notch, PWA) | `~/.claude/skills/mobile-native/SKILL.md` |
| Overflow and truncation fixes for long data | `~/.claude/skills/break-ui/SKILL.md` (failure signatures) |
| Polish details beyond section 10 | `~/.claude/skills/make-interfaces-feel-better/SKILL.md` |
| Frontend performance work | `~/.claude/skills/performance-optimization/SKILL.md` |
| Fonts: pairing, loading, OpenType features | `../sources/impeccable/reference/typography.md` |
| Building a palette or fixing contrast | `../sources/impeccable/reference/color-and-contrast.md` |
| Grid systems, optical adjustments, dense layouts | `../sources/impeccable/reference/spatial-design.md` |
| Labels, errors, empty states, onboarding copy | `../sources/impeccable/reference/ux-writing.md` |
