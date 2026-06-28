# Tool Selection Reference

Use this reference when the task needs detailed tool comparison.

## Precision Documentation Assets

| Task | Best toolchain | Why |
| --- | --- | --- |
| Configuration flow, architecture, command relationship | SVG template, D2, draw.io, Graphviz, PlantUML | Precise, editable, versionable |
| Hand-drawn concept diagram | Excalidraw -> SVG | Friendly visual style with editable source |
| Multi-diagram docs site | Kroki self-hosted or CI rendering | One renderer for multiple DSLs |
| README SVG preview as PNG | `rsvg-convert`, `resvg`, ImageMagick, macOS `sips` | Local, deterministic export |

Avoid AI raster images for exact flows, command names, tables, and text-heavy diagrams.

## README Visual Assets

| Task | Best toolchain | Notes |
| --- | --- | --- |
| Static banner / OG card | Satori + resvg-js + Sharp | Code-generated, consistent across repos |
| Simple status card | Handwritten SVG | Small, diffable, no dependencies |
| Complex HTML/CSS visual | Playwright screenshot | Use fixed viewport, fonts, browser version |
| Social share PNG | SVG -> PNG with resvg/Sharp | Commit SVG, generate PNG when needed |

## Terminal and Code

| Task | Best toolchain | Notes |
| --- | --- | --- |
| CLI demo | VHS | Keep `.tape` source, export short GIF/MP4 |
| Terminal screenshot | VHS PNG frame or terminal screenshot | Prefer scripted source when possible |
| Code snippet visual | Carbon or Satori template | Keep real Markdown code block too |

## Local AI Image Generation

| Task | Best toolchain | Notes |
| --- | --- | --- |
| Node-based image workflow | ComfyUI | Best for reusable visual workflows |
| Python automation | Diffusers | Best for scripts and CI-like experiments |
| Interactive inpainting / canvas | InvokeAI | Good for iterative editing |
| Quick SDXL draft | Fooocus | Low friction but long-term model support is weaker |
| Legacy SD plugin ecosystem | AUTOMATIC1111 | Watch AGPL and extension compatibility |
| Lightweight C/C++ local inference | stable-diffusion.cpp | Useful for experiments and CPU checks |

Model license is separate from tool license.

## Cloud AI Image Generation

| Task | Recommended | Notes |
| --- | --- | --- |
| API automation | OpenAI Images, Gemini image, BFL FLUX, Ideogram API | Paid or metered; clear automation story |
| High-aesthetic concept art | Midjourney | Strong visuals, no official public API |
| Commercial-safe Adobe workflow | Adobe Firefly | Good for Adobe ecosystem |
| Fast layout and social assets | Canva, Figma | Product UI, not stable image API |
| Explainer diagrams | Napkin | Free tier often branded; paid for SVG/no branding |
| Logo/type exploration | Ideogram, Recraft, Krea | Verify free-tier privacy and commercial rights |

