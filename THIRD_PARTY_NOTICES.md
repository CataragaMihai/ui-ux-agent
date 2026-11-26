# Third-party notices

The agent itself (`agents/ui-ux.md` and `skills/ui-ux/` except `sources/`) is original work under this repository's [LICENSE](LICENSE). Its core tools summarize and cite the skills below.

Every other folder in `skills/` is a third-party skill, bundled so the agent works out of the box. Each stays under its own license; the full texts are in [`licenses/`](licenses/). Copies are unchanged except where noted.

| Skills | Upstream | License | Copyright |
|---|---|---|---|
| `ui-ux/sources/impeccable`, `ui-ux/sources/shape` | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) (commit a5db82143c) | Apache-2.0 ([text](licenses/impeccable.txt), NOTICE in the folder) | Paul Bakaus; builds on Anthropic's frontend-design skill |
| animate, animation-vocabulary, apple-design, break-ui, emil-design-eng, find-animation-opportunities, improve-animations, mobile-native, review-animations | [emilkowalski/skills](https://github.com/emilkowalski/skills) | MIT ([text](licenses/emilkowalski-skills.txt)) | Emil Kowalski |
| design-taste-frontend-v2, gpt-taste, high-end-visual-design, image-to-code, imagegen-frontend-web, industrial-brutalist-ui, minimalist-ui, redesign-existing-projects, stitch-design-taste | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) (October 2026 layout) | MIT ([text](licenses/taste-skill.txt)) | Leonxlnx |
| accessibility, browser-qa, design-system, frontend-a11y, frontend-design-direction, frontend-patterns, liquid-glass-design, make-interfaces-feel-better, motion-advanced, motion-foundations, motion-patterns, swiftui-patterns | [affaan-m/everything-claude-code](https://github.com/affaan-m/everything-claude-code) | MIT ([text](licenses/everything-claude-code.txt)) | Affaan Mustafa |
| frontend-ui-engineering, performance-optimization | [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | MIT ([text](licenses/addyosmani-agent-skills.txt)) | Addy Osmani |
| grilling, prototype-throwaway (upstream name `prototype`) | [mattpocock/skills](https://github.com/mattpocock/skills) | MIT ([text](licenses/mattpocock-skills.txt)) | Matt Pocock |
| gstack-design-review (upstream `design-review`) | [garrytan/gstack](https://github.com/garrytan/gstack) | MIT ([text](licenses/gstack.txt)) | Garry Tan |
| ui-ux-pro-max | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | MIT ([text](licenses/ui-ux-pro-max-skill.txt)) | Next Level Builder |
| humanizer | [blader/humanizer](https://github.com/blader/humanizer) | MIT ([text](licenses/humanizer.txt)) | Siqi Chen |
| web-design-guidelines | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | MIT (stated in the upstream README) | Vercel |
| playwright-cli | [microsoft/playwright-cli](https://github.com/microsoft/playwright-cli) | Apache-2.0 ([text](licenses/playwright-cli.txt)) | Microsoft |

## Changes made to bundled skills

- `ui-ux/sources/impeccable`: template placeholders replaced with agent-neutral wording and relative paths (see its `SOURCE.md`).
- `prototype-throwaway` and `gstack-design-review`: renamed so they don't collide with other skills of the same name.
- `ui-ux-pro-max`: script paths changed from `${CLAUDE_PLUGIN_ROOT}/.claude/skills/ui-ux-pro-max/` to `~/.claude/skills/ui-ux-pro-max/`, so it runs as a plain skill instead of a plugin.
- Reference-only skills carry `disable-model-invocation: true`: Claude won't trigger them on its own, but the agent reads them by path and you can still call them with `/name`. This applies to the everything-claude-code skills, ui-ux-pro-max, the taste presets, gstack-design-review, web-design-guidelines, prototype-throwaway, and Emil Kowalski's animation-vocabulary, find-animation-opportunities, improve-animations, mobile-native and review-animations.
