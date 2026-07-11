# Repository Guidelines

- GitHub: `kt-aicoding/skill-image`
- Category: standalone Codex skill repository.
- Installed skill name: `skill-image`; repository name is also `skill-image`.

## Editing Rules

- Keep the installable Skill under `skill/skill-image/`.
- Use the Skill for visual-tool selection and workflow planning; direct image generation or editing belongs to the available image-generation tool.
- Keep the frontmatter `description` at or below 140 characters and preserve the planning-versus-direct-editing boundary.
- Keep scenario selection deterministic in `scripts/recommend-image-tool.sh`, SVG export deterministic in `scripts/export-svg.sh`, and detailed comparisons in `references/`.
- Treat prices, free tiers, model licenses, and commercial-use terms as time-sensitive; verify current official sources before changing those claims.
- Never add private assets, API keys, tokens, cookies, or copied environment values.

## Validation

```bash
validator="${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator/scripts/quick_validate.py"
python3 "$validator" skill/skill-image
bash -n skill/skill-image/scripts/recommend-image-tool.sh
bash -n skill/skill-image/scripts/export-svg.sh
git diff --check
```
