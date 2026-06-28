---
name: skill-image
description: Guide image, diagram, screenshot, logo/banner, README visual asset, and CLI demo tool selection. Use when choosing between SVG, D2, draw.io, Excalidraw, Playwright screenshots, VHS, Satori/resvg/Sharp, Remotion, ComfyUI, Diffusers, OpenAI/Gemini/FLUX/Ideogram, or other local/free/cloud image generation tools; also use when the user asks what image tool fits a scenario or asks for commercial/free/licensing tradeoffs.
---

# Skill Image

Use this skill to choose the right visual asset workflow before generating or editing images. Prefer precise, maintainable sources for documentation; use AI image generation for direction and creative exploration; always surface licensing limits for commercial or brand use.

## Decision Workflow

1. Identify the asset type:
   - precise documentation diagram
   - README banner / OG image
   - CLI terminal demo
   - Web UI / app screenshot
   - code screenshot
   - logo / icon / brand direction
   - marketing illustration / product image
   - video / motion asset
2. Identify constraints:
   - free-only, local-only, open-source-only, or paid API acceptable
   - commercial use, privacy, or brand/trademark sensitivity
   - output format: SVG, PNG, WebP, GIF, MP4, PDF
   - automation level: one-off manual, scripted local, CI, or API
   - available hardware for local AI image generation
3. Pick the simplest workflow that preserves source editability.
4. If the output will be used commercially, apply the licensing checklist before finalizing.

## Default Tool Choices

| Scenario | Default recommendation | Avoid by default |
| --- | --- | --- |
| README architecture / config flow / command explanation | SVG assets, D2, draw.io, Excalidraw, Graphviz, PlantUML; export to SVG | AI-generated raster diagrams |
| README banner / OG card | SVG template or Satori -> SVG -> resvg/Sharp PNG | Full browser screenshot unless layout needs real CSS |
| CLI demo | VHS -> GIF/MP4, keep `.tape` source | Manual screen recording without source |
| Web UI screenshot | Playwright screenshot, fixed viewport/fonts/browser | Manual screenshot for repeatable docs |
| Code screenshot | Keep copyable code block; optional Carbon/Satori image as decoration | Replacing readable code with image-only code |
| Logo / brand direction | AI image tools for drafts, then vector redraw and trademark check | Treating free AI output as final logo |
| Local AI generation | ComfyUI for workflows, Diffusers for Python automation | Assuming tool license covers model license |
| Cloud AI generation | OpenAI/Gemini/FLUX/Ideogram for paid API automation | Midjourney for official API automation |
| Video / motion | Remotion if license conditions fit; VHS for terminal | Treating Remotion as unconditional free OSS |

## Reference Routing

Read only the reference needed for the current task:

- `references/tool-selection.md`: detailed matrix for local, open-source, cloud, diagram, screenshot, and video tools.
- `references/recipes.md`: concrete workflows for README diagrams, CLI demos, logo drafts, screenshots, and AI image experiments.
- `references/licensing.md`: commercial-use, free-tier, model-license, and brand-risk checklist.
- `references/sources.md`: official source links for pricing, docs, and licenses.

## Output Rules

- State the recommended toolchain and one fallback.
- Explain why the choice fits the scenario in one or two concrete tradeoffs.
- For README/documentation assets, prefer committing editable source plus rendered SVG/PNG.
- For AI-generated brand or marketing assets, mark outputs as drafts unless licensing and trademark checks are complete.
- When the user asks for “free”, distinguish local-free, open-source-free, free-tier, and commercial-free.

## Script

Use `scripts/recommend-image-tool.sh <scenario>` for a quick deterministic recommendation. Supported scenarios include:

```text
readme-diagram
readme-banner
cli-demo
web-screenshot
code-screenshot
logo
local-ai
cloud-ai
video
```

