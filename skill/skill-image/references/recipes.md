# Recipes

Use these recipes when the user asks how to implement the selected workflow.

## README Diagram

1. Use SVG, D2, draw.io, Graphviz, or PlantUML as the source.
2. Export final artifact to `assets/readme/<name>.svg`.
3. Reference it in README:

```md
![Diagram](assets/readme/<name>.svg)
```

4. If PNG is needed:

```bash
"<skill-directory>/scripts/export-svg.sh" assets/readme tmp/readme-images
```

## README Banner / OG Image

Use this stack when consistent visual style matters across projects:

```text
JSX/HTML-like template
-> Satori SVG
-> resvg-js PNG
-> Sharp resize/compress
```

For a one-off banner, handwritten SVG is usually enough.

## CLI Demo

Use VHS:

```text
demo.tape -> demo.gif / demo.mp4
```

Keep the `.tape` file in the repo. Keep GIFs short; use MP4 or release assets for long demos.

## Web UI Screenshot

Use Playwright:

```text
start dev server
-> open page
-> fixed viewport
-> page.screenshot()
-> save PNG/WebP
```

Pin fonts and viewport for repeatability.

## Logo Direction Draft

1. Generate several directions with ComfyUI, Diffusers, OpenAI, Gemini, FLUX, Ideogram, Krea, or Recraft.
2. Pick a direction, not a final logo.
3. Redraw as vector in Figma, Inkscape, Affinity, or Illustrator.
4. Run licensing and trademark checks.
5. Save final as SVG and keep generation notes.

## Local AI Experiment

Prefer:

- ComfyUI when visual workflow reuse matters.
- Diffusers when Python automation matters.
- FLUX.1 schnell or FLUX.2 klein 4B when Apache-2.0-compatible model weights are required.

Record model, license, prompt, seed, and date.
