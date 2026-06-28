# skill-image

指导 AI coding agent 在不同场景下选择合适的生图、图示、截图、README 配图和视觉资产工具。

这个仓库提供一个可安装的 skill：`skill-image`。它不负责直接生成所有图片，而是负责在任务开始时做正确的工具选择：

- README 精确图示用 SVG / D2 / draw.io，而不是 AI 位图。
- CLI 演示用 VHS。
- Web UI 截图用 Playwright。
- logo / banner 方向稿可用 ComfyUI、Diffusers、OpenAI、Gemini、FLUX、Ideogram。
- 商业资产必须检查工具、模型、输出权利和商标风险。

## 目录

```text
skill/
  skill-image/
    SKILL.md
    agents/openai.yaml
    references/
      tool-selection.md
      recipes.md
      licensing.md
      sources.md
    scripts/
      recommend-image-tool.sh
```

## 安装到 Codex skills

一行安装：

```bash
tmpdir="$(mktemp -d)" && git clone --depth 1 https://github.com/kt-aicoding/skill-image.git "$tmpdir" && mkdir -p "${CODEX_HOME:-$HOME/.codex}/skills" && rm -rf "${CODEX_HOME:-$HOME/.codex}/skills/skill-image" && cp -R "$tmpdir/skill/skill-image" "${CODEX_HOME:-$HOME/.codex}/skills/skill-image"
```

本地开发时也可以从当前目录复制：

```bash
mkdir -p "${CODEX_HOME:-$HOME/.codex}/skills"
cp -R skill/skill-image "${CODEX_HOME:-$HOME/.codex}/skills/"
```

## 使用

```text
Use $skill-image to choose the best tooling for a README diagram and logo draft.
```

或者直接说：

```text
我需要给一个 CLI 项目做 README 图示、终端 demo 和 logo 方向稿，帮我选择工具和流程。
```

## 快速脚本

```bash
skill/skill-image/scripts/recommend-image-tool.sh readme-diagram
skill/skill-image/scripts/recommend-image-tool.sh cli-demo
skill/skill-image/scripts/recommend-image-tool.sh logo
```

## 验证

```bash
python3 "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator/scripts/quick_validate.py" skill/skill-image
bash -n skill/skill-image/scripts/recommend-image-tool.sh
```

如果当前 Codex 环境没有安装 `skill-creator` 系统 skill，至少运行 `bash -n` 并检查 `skill/skill-image/SKILL.md`、`agents/openai.yaml`、`references/*.md` 是否存在。
