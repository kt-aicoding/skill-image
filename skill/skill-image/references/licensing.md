# Licensing Checklist

Use this when assets may be used publicly, commercially, in logos, or in customer-facing docs.

## Four Layers

| Layer | Check |
| --- | --- |
| Tool license | Is the software free for this user/team/company size? |
| Model license | Are weights commercial-use compatible? Are there revenue thresholds or non-commercial limits? |
| Output rights | Does the platform grant commercial rights to generated outputs? Is free-tier output public, watermarked, or branded? |
| Third-party rights | Any people, brands, fonts, templates, trademarks, or style imitation risks? |

## Red Flags

- User says “free” but does not specify personal, commercial, local, or open-source.
- Free-tier output is public or watermarked.
- Model is `dev`, `non-commercial`, or community checkpoint without clear model card.
- Asset is a logo, icon, mascot, brand mark, or product packaging.
- Output contains real people, brand names, exact product images, or recognizable third-party IP.

## Required Record for AI Assets

Save or report:

```yaml
tool: ""
model: ""
model_license: ""
platform_plan: ""
prompt: ""
seed: ""
date: ""
commercial_review: pending
notes: ""
```

## Practical Rule

Treat AI outputs as drafts until the licensing record and trademark/similarity review are complete. For README diagrams, prefer non-AI SVG sources to avoid licensing ambiguity.

