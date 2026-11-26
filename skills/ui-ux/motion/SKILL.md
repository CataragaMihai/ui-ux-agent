---
name: ui-ux-motion
description: Bring a UI to life at the level the intensity dial sets - feedback, transitions, page-load choreography, scroll moments, easing, duration, springs, gestures, interruption, reduced motion. Use whenever something animates or reacts to input. Part of the shared UI/UX agent.
---

# Motion

Compressed from animate (+ RECIPES), emil-design-eng, apple-design, make-interfaces-feel-better and Impeccable's motion and interaction references. The rulings in the [agent file](../AGENT.md) override anything here, especially ruling 1 (input feedback may animate) and ruling 2 (bounce).

**This file is the summary; the sources hold the method.** When a row in "Go deeper" matches the task, reading that file is required. If the task is one of the common components (button press, dropdown, tooltip, modal, drawer, toast, accordion, stagger, hold-to-confirm, tab indicator, scroll reveal, drag-to-dismiss, crossfade), **start from `animate/RECIPES.md`**, not from a blank file. List every file you read in your report.

Two failure modes, and the first is worse: animating something that shouldn't move, and animating the right thing with the wrong ingredients (`ease-in`, `scale(0)`, keyframes on a toast, a sluggish duration). **Zero lines of motion is a valid result.** When the gate says no, say so and offer the non-motion alternative (an instant state change, a static affordance).

Make the call and give the reason in one line. Never hand the user a menu of motion options.

## 0. Motion by dial

The gate (section 1) decides each element; the dial (agent file) decides how alive the page is as a whole. The user wants sites "alive, not static": at dial 3 and above, a page with only hover states is under-built.

| Dial | Motion budget |
|---|---|
| 1 Quiet | Feedback only: press, hover, focus, state changes. No load choreography. |
| 2 Refined | Plus gentle transitions between states and one restrained entrance (fade + 8 px rise, under 400 ms total). |
| 3 Distinctive | Plus one orchestrated page load (staggered reveal of the key elements) and motion inside the signature moments. |
| 4 Bold | Plus scroll-linked moments (reveals, pinned or scrubbed sections), cursor- or gesture-driven pieces, a motion idea that carries the concept. |
| 5 Explosive | Plus showpiece motion: scroll-driven storytelling, WebGL or 3D when the brief justifies it (ruling 5), sound only if the user asks. |

At every level: UI controls keep the section 4 timings (under 300 ms); expressive moments may run longer but never block input or delay content; reduced-motion versions ship with them (section 12). Product surfaces stay at 1-2 whatever the dial. For dial 4-5 choreography, read `motion-foundations` (Go deeper) before building.

## Signature moments

A signature moment is the motion the site is remembered for, so it gets a different standard from UI motion:
- **Read its routed specialists first** (the skill plan in `DESIGN.md`): apple-design for depth, material and physical motion; emil-design-eng for polish; motion-foundations/-patterns/-advanced for scroll scenes.
- **Choreograph per viewport.** Phone and desktop get their own camera, scale and timing (agent file, Signature moments). Fitting one scene to the viewport with a single scale factor is the trap: it fills a phone and leaves a desktop empty.
- **Scrubbed scenes:** map scroll progress to stages with eased segments, drive transforms per element (not a parent CSS variable), keep every frame meaningful, give each stage a reading pause, and keep 3D planes from intersecting (move them along the view axis instead).
- **CSS 3D traps:** `opacity` below 1 on a `preserve-3d` element flattens it (fade the faces instead); Safari honors `backface-visibility` only on elements with their own 3D transform; 2D-transformed children can escape the back-face hiding in Chrome.
- **Judged by the wow-moment gate** (audit, section 6), frame by frame, before the rest of the motion is polished.

## 1. Gate: should it move at all?

| How often the user sees it | Motion |
|---|---|
| 100+ times a day (shortcuts, palette toggles, list navigation) | None, unless the motion *is* the input feedback (ruling 1). Raycast has no open/close animation, and that is right. |
| Tens of times a day (hover, tabs) | Near-imperceptible or none |
| Occasional (modals, drawers, toasts) | Standard |
| Rare (first run, success, celebration) | Delight lives here |

Name the purpose in one word, or don't animate:
- **Feedback**: the interface heard the user.
- **Spatial**: where something came from or went.
- **State**: a change made legible.
- **Bridge**: content that would otherwise teleport.
- **Explain**: how something works (marketing, onboarding).
- **Delight**: rare tier only.

Data the user is reading or acting on never moves for style. Decorative mouse-tracking belongs on a marketing page, not on a chart in a tool.

## 2. Tool: cheapest that works

| Need | Tool |
|---|---|
| Hover, press, color, a class or attribute toggle | CSS transition |
| Enter on mount without JS state | CSS `@starting-style` (fallback: a `data-mounted` attribute set after mount) |
| Predetermined motion that must stay smooth while the page is busy | CSS animation (off the main thread) |
| Programmatic control without a library | WAAPI (`element.animate()`) |
| Springs, layout and exit animations, gesture-driven values | Motion (motion.dev) |

CSS beats JS under load: `requestAnimationFrame` animations drop frames while the browser loads, parses or paints. Don't add a library for a fade. When the task is a component (dropdown, dialog, toast, command menu), use an accessible primitive from the project's stack instead of hand-rolling it.

## 3. Properties

- Animate `transform` and `opacity` (and `clip-path`, `filter: blur()` sparingly). Never `width`, `height`, `margin`, `padding`, `top` or `left`. Height reveals: `grid-template-rows: 0fr` to `1fr`.
- Never start from `scale(0)`: use `scale(0.95)` (0.9-0.97) with `opacity: 0`. Nothing real appears from nothing.
- Popovers, dropdowns, menus and tooltips scale from their trigger (`transform-origin: var(--transform-origin)` in Base UI or Radix). Modals stay centered.
- `translateY(100%)` moves an element by its own height, whatever its content. Prefer percentages to hard-coded pixels.
- `scale()` scales children too (text, icons). That's intended for press feedback.
- In Motion, `x`/`y`/`scale` shorthands run on the main thread and drop frames under load. Use the full `transform` string: `animate={{ transform: "translateX(100px)" }}`.
- Don't drive a child's transform through a CSS variable on its parent: changing an inherited variable recalculates styles for every child. Set `transform` on the element itself.
- Never `transition: all` or `will-change: all`. Name the properties. Use `will-change` only to fix a first-frame stutter on `transform`, `opacity` or `filter`.

## 4. Easing and duration

| Situation | Easing |
|---|---|
| Enter or exit | `--ease-out: cubic-bezier(0.23, 1, 0.32, 1)` |
| Moving or morphing on screen | `--ease-in-out: cubic-bezier(0.77, 0, 0.175, 1)` |
| Drawer, sheet | `--ease-drawer: cubic-bezier(0.32, 0.72, 0, 1)` |
| Hover, color | `ease` |
| Progress, marquee | `linear` |

- **Never `ease-in` on UI.** It delays the first movement, the moment the user watches most closely: a 300 ms `ease-in` dropdown feels slower than a 300 ms `ease-out` one.
- **No invented curves.** Use the table, the project's tokens, or a curve from easing.dev or easings.co. Built-in `ease-out` is too weak for deliberate motion.
- Durations: press 100-160 ms, tooltip and small popover 125-200 ms, dropdown and select 150-250 ms, modal and drawer 200-500 ms, marketing can be longer. **UI motion stays under 300 ms.**
- Exits are shorter and quieter than entrances (~150 ms).
- Stagger list entrances 30-80 ms apart (opacity + `translateY(8px)`), and never block input during a stagger.

**Perceived speed matters as much as real speed.** A 180 ms select feels more responsive than a 400 ms one. A faster spinner makes the same load feel shorter. Once one tooltip is open, open neighbors instantly with no animation.

**Match motion to the component's personality.** A professional dashboard is crisp and fast. A playful component can be softer or bouncier. Sonner's toasts feel elegant partly because they are slightly slower and use `ease`, in harmony with the design. Keep one motion vocabulary (tokens) across the product.

## 5. Springs

Use springs for anything the pointer drives or that can be grabbed mid-flight: drag with momentum, sheets, things that should feel alive, decorative mouse-tracking. A spring has no fixed duration; it settles from its parameters and starts from the current value, so new input just changes the target.

| Interaction | Apple damping / response | Motion equivalent |
|---|---|---|
| Default UI, move or reposition | 1.0 / 0.4 s | `{ type: "spring", bounce: 0, duration: 0.4 }` |
| Drawer or sheet released after a drag | 0.8 / 0.3 s | `{ type: "spring", bounce: 0.2, duration: 0.3 }` |
| Rotation | 0.8 / 0.4 s | `{ type: "spring", bounce: 0.2, duration: 0.4 }` |

Default to critically damped (`bounce: 0`). Add bounce (0.1-0.3) only when a momentum gesture preceded it (a flick, a throw) or the object is playful (ruling 2). Overshoot on a menu that just faded in feels wrong.

Decorative mouse-tracking: pass the value through `useSpring(value, { stiffness: 100, damping: 10 })` instead of setting it directly, which feels mechanical. If it were a functional chart, no motion at all would be better.

## 6. Interruption

- **Animate from the current on-screen value, never from the old target.** On interrupt, read the live transform and start from there. Springs do this by default.
- Anything that can fire twice in a second uses **transitions** (they retarget) or springs, never keyframes (they restart from zero). Keyframes are for staged one-shot entrances and loading loops.
- **Never lock out input during a transition.** The user must be able to grab, reverse or dismiss mid-flight.
- When a gesture reverses, carry the velocity (springs do); a hard cut between two animations feels like a wall.
- **Exit the way it entered.** A toast that slides in from the bottom leaves through the bottom; that symmetry is what makes swipe-to-dismiss feel obvious.
- **Asymmetric timing:** slow where the user decides (hold-to-confirm: 2 s linear), fast where the system responds (release: 200 ms ease-out).

## 7. Feedback and response

- **Respond on pointer-down, not on release.** Highlight the instant something is pressed. Remove artificial delays, debounces and transition waits on the input path.
- Pressed buttons: `scale(0.96-0.98)` over 100-160 ms on `:active`.
- During a drag or slider, update 1:1 with the pointer the whole way, not only at the end.
- **Optimistic UI** for low-stakes actions (likes, toggles, reordering): update at once, reconcile later, roll back visibly on failure. Not for payments or destructive actions.
- Progress for anything over ~1 s; show real progress (counts, steps) when it's known.
- **Icon swaps**: crossfade with opacity, scale (0.8 to 1) and a little blur instead of an instant swap.
- **A crossfade that won't settle**: add `filter: blur(2px)` during the transition so the two states read as one object. Keep blur under ~20px; heavy blur is expensive, especially in Safari.
- Undo beats confirmation for reversible destructive actions: remove at once, show an undo toast, delete when it expires.

## 8. Gestures and drag

- `setPointerCapture` on pointer-down so tracking continues outside the element.
- **Respect the grab offset**: the element stays under the finger where it was grabbed; snapping its center to the pointer breaks the illusion.
- Keep a short position and time history (last few `pointermove`s) to get the release velocity.
- **Direction lock**: wait for ~10px of movement before committing to an axis, then track 1:1. Recognize competing gestures in parallel and cancel the losers once intent is clear.
- **Dismiss on speed or distance**: `velocity = |distance| / elapsedMs`. Dismiss if past the threshold or `velocity > 0.11` px/ms; a flick is enough.
- **Project the momentum**, then snap to the target nearest the projected point (Apple's formula):
  `project(v) = (v / 1000) * rate / (1 - rate)`, `rate` ≈ 0.998 (0.99 for snappier), `v` in px/s.
- **Hand off velocity**: start the release spring with the finger's velocity so there's no seam between dragging and animating.
- **Rubber-band at edges** instead of a hard stop: `offset = (over * dim * 0.55) / (dim + 0.55 * |over|)`.
- Ignore extra touch points once a drag has started (switching fingers must not make it jump).
- Make gestures discoverable: peek a hidden action, or always offer a visible fallback (a menu item for swipe-to-delete).

## 9. clip-path techniques

- **Reveal**: `clip-path: inset(0 100% 0 0)` to `inset(0 0 0 0)`; hardware-accelerated, no layout cost.
- **Tabs with a perfect color change**: duplicate the tab list styled as active, clip it to the active tab, animate the clip.
- **Hold to confirm**: an overlay clipped from the right fills over 2 s linear on `:active`, snaps back in 200 ms ease-out on release.
- **Image reveal on scroll**: `inset(0 0 100% 0)` to `inset(0 0 0 0)` when it enters the viewport (`IntersectionObserver`, once, ~100px early).
- **Comparison slider**: two stacked images, clip the top one by the drag position.

## 10. Input-driven animation (typewriter keys, game input)

Per ruling 1: start in the same frame as the input, finish within ~120 ms, never queue or delay input, collapse repeated presses into the latest state, and provide a reduced-motion variant (a color or depth change instead of travel). For long processes (an algorithm trying 475k keys), animate **representative** progress tied to real events. Never delay a result to let an animation finish.

## 11. 3D scenes

- Keep text, controls and results as real HTML over or beside the canvas, so selection, accessibility and mobile keyboards still work.
- Lazy-load the 3D bundle. Render on demand when idle (`frameloop="demand"` in React Three Fiber).
- Models need a separate node for each moving part (keys, carriage, roller). Check this before committing to a model.
- Provide a static fallback for reduced motion and low-power devices.

## 12. Accessibility of motion

- `prefers-reduced-motion: reduce` means fewer and gentler animations, not none: keep opacity and color changes that aid understanding, replace travel, springs and parallax with short crossfades, drop overshoot. In React: `useReducedMotion()`.
- `prefers-reduced-transparency: reduce`: make translucent surfaces solid (raise opacity, drop the blur).
- `prefers-contrast: more`: near-solid backgrounds and defined borders.
- Gate hover motion behind `@media (hover: hover) and (pointer: fine)`; touch fires false hovers on tap. Never put functionality behind hover only.
- Nothing flashes more than 3 times per second. Avoid full-viewport moving backgrounds and slow looping oscillations (~0.2 Hz). Ease dark/light theme switches instead of jumping brightness.

## 13. Checking feel

Code can't show feel. For anything that depends on it:
- Play it at 2-5x duration or in the DevTools Animations panel, and step frame by frame. Look for: two states visibly overlapping in a crossfade, abrupt starts or stops, the wrong `transform-origin`, properties out of sync.
- Test gestures on a real phone (local dev server by IP, Safari remote devtools), not only in the simulator.
- Look again later with fresh eyes; timing problems show up on the second viewing.

## Never ship

| Never | Instead |
|---|---|
| `transition: all` | Named properties |
| `scale(0)` entrance | `scale(0.95)` + `opacity: 0` |
| `ease-in` on UI, built-in `ease-out` on deliberate motion | `--ease-out` or a curve from the table |
| Animation on a 100+/day keyboard action (unless ruling 1) | No animation |
| UI motion over 300 ms without a reason | 150-250 ms |
| `transform-origin: center` on a trigger-anchored popover | `var(--transform-origin)` (modals exempt) |
| Keyframes on toasts, toggles, anything fired rapidly | Transitions or springs |
| Animating layout properties | `transform` / `opacity` / `clip-path` |
| Motion `x`/`y`/`scale` props under load | Full `transform` string |
| Ungated hover motion, hover-only functionality | `(hover: hover) and (pointer: fine)`, a visible alternative |
| Missing reduced-motion variant | A gentler variant, not zero |
| Input locked during a transition | Interruptible motion |
| Everything entering at once | 30-80 ms stagger |

## Output

Write the code, then at most a few lines: the **gate result** (frequency tier and purpose; anything rejected and why), the **ingredients** (tool, properties, curve, duration or spring), and **what to feel-check** if feel can't be judged from code (section 13).

## Done when

The purpose is named, values come from the tables or project tokens, reduced-motion and hover gating ship with it, input stays live during motion, and anything that depends on feel was watched slowed down in the browser.

## Go deeper (required when the trigger matches)

The skill plan (plan, section 5) routes these from the brief before the build starts. This table is the fallback for needs found mid-build; add any file you read to the skill plan and the ledger.


| When | Read before building |
|---|---|
| Building any of the common components listed at the top | `~/.claude/skills/animate/RECIPES.md` (start from the recipe), with `~/.claude/skills/animate/SKILL.md` |
| Polishing component feel, clip-path tricks, Sonner-style components, component API design | `~/.claude/skills/emil-design-eng/SKILL.md` |
| Drag, swipe, sheets, carousels, momentum, velocity, translucent materials, audio and haptic feedback | `~/.claude/skills/apple-design/SKILL.md` |
| Touch, mobile keyboards, safe areas, scroll behavior, PWAs | `~/.claude/skills/mobile-native/SKILL.md` |
| Forms, focus, loading, overlays, keyboard patterns | `../sources/impeccable/reference/interaction-design.md` |
| Motion timing and reduced-motion details | `../sources/impeccable/reference/motion-design.md` |
| Polish details: radius, optical alignment, hit areas, icon swaps | `~/.claude/skills/make-interfaces-feel-better/SKILL.md` |
| Auditing a codebase for missing or bad motion | `~/.claude/skills/find-animation-opportunities/SKILL.md`, `~/.claude/skills/improve-animations/SKILL.md` |
| Reviewing someone's animation code | `~/.claude/skills/review-animations/SKILL.md` |
| Naming an effect for a prompt or a designer | `~/.claude/skills/animation-vocabulary/SKILL.md` |
| Scroll-driven, timeline or choreographed motion systems | `~/.claude/skills/motion-foundations/SKILL.md` (and `motion-patterns`, `motion-advanced`) |
