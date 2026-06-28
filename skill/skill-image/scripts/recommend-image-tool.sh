#!/usr/bin/env bash
set -euo pipefail

scenario="${1:-}"

usage() {
  cat <<'USAGE'
Usage:
  recommend-image-tool.sh <scenario>

Scenarios:
  readme-diagram
  readme-banner
  cli-demo
  web-screenshot
  code-screenshot
  logo
  local-ai
  cloud-ai
  video
USAGE
}

case "$scenario" in
  readme-diagram)
    echo "Use SVG/D2/draw.io/Excalidraw/Graphviz/PlantUML, export to SVG, commit editable source."
    echo "Avoid AI raster diagrams for precise command/config flows."
    ;;
  readme-banner)
    echo "Use handwritten SVG for one-off banners; use Satori -> SVG -> resvg-js/Sharp for repeatable OG cards."
    ;;
  cli-demo)
    echo "Use VHS. Commit the .tape source; export short GIF/MP4 for README."
    ;;
  web-screenshot)
    echo "Use Playwright screenshot with fixed viewport, fonts, and browser version."
    ;;
  code-screenshot)
    echo "Keep Markdown code blocks copyable. Use Carbon/Satori images only as decorative extras."
    ;;
  logo)
    echo "Use AI tools only for direction drafts, then redraw as vector and run license/trademark checks."
    echo "Good draft tools: ComfyUI, Diffusers, OpenAI, Gemini, FLUX, Ideogram, Recraft, Krea."
    ;;
  local-ai)
    echo "Use ComfyUI for reusable visual workflows; Diffusers for Python automation."
    echo "Check model license separately from tool license."
    ;;
  cloud-ai)
    echo "Use OpenAI/Gemini/BFL FLUX/Ideogram for API automation. Avoid Midjourney for official API workflows."
    ;;
  video)
    echo "Use VHS for terminal demos. Use Remotion for programmatic video only if license conditions fit."
    ;;
  ""|-h|--help|help)
    usage
    ;;
  *)
    echo "error: unknown scenario: $scenario" >&2
    usage >&2
    exit 1
    ;;
esac

