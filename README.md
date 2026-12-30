# frontline-training-longimage

把真实 APP 截图做成一张 1080px 宽的一线业务操作培训长图。只丢截图也可以开工。

这是一个 Codex / Cursor / Antigravity / Claude 等主流 Agent 通用 Skill。同事安装后，不用喊 skill 名字。丢预发截图，再说「做这个业务的培训长图」「出一张长图」或「给一线做个操作指南」即可。

## 安装

把仓库克隆到当前 Agent 的 skills 目录即可，例如：

```bash
# Cursor
git clone https://github.com/moirafe1094-Fe/frontline-training-longimage.git \
  ~/.cursor/skills/frontline-training-longimage

# Codex
git clone https://github.com/moirafe1094-Fe/frontline-training-longimage.git \
  ~/.codex/skills/frontline-training-longimage

# Claude
git clone https://github.com/moirafe1094-Fe/frontline-training-longimage.git \
  ~/.claude/skills/frontline-training-longimage
```

也可以放到当前项目的 skills 目录，例如 `.cursor/skills/`、`.codex/skills/`、`.claude/skills/` 或 `.agents/skills/`。Antigravity 等其他主流 Agent 同样按该产品的 Skill 目录安装。

## 怎么用

最短路径：

1. 打开 Agent 对话
2. 丢入 APP 截图
3. 直接说：`做这个业务的培训长图`、`出一张长图`，或 `给一线做个操作指南`

不用提 skill 名字。

建议同时提供这些信息，图会更准：

- 功能名称
- 二级模块和操作端口，例如 `临期售后审核·SFA`
- 适用角色，以及哪张图是哪个角色视角
- PRD 链接或需求说明
- 是否需要脱敏

没有 PRD 时，skill 会按截图里的页面标题、按钮和路径还原步骤。看不清的地方会先问，不会编造界面。

## 交付物

一张 PNG：`功能名称_一线业务操作指南.png`

对话里应直接看到这张图。HTML/CSS 只是内部排版文件。

## 本地渲染

需要本机 Chrome 或 Chromium，以及 Python 3 和 Pillow。

```bash
python3 -m pip install pillow
scripts/render.sh templates/starter.html /tmp/longimage-preview.png
```

`templates/starter.html` 只是版式骨架，正式出图时要换成当次功能的文案和真实截图。

## 目录

- `SKILL.md`：给 Agent 的完整出图规则
- `templates/starter.html`：1080px 长图骨架
- `scripts/render.sh`：Chrome 无头渲染并裁掉底部空白
- `references/qa-checklist.md`：出图后检查项

## 许可

MIT
