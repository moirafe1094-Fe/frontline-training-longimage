# frontline-training-longimage

把真实 APP 截图做成一张 1080px 宽的一线业务操作培训长图。只丢截图也可以开工。

这是一个 Cursor / Grok Build Agent Skill。同事安装后，在对话里丢预发截图，并说「生成一线操作培训长图」即可。

## 安装

```bash
git clone https://github.com/moirafe1094-Fe/frontline-training-longimage.git \
  ~/.cursor/skills/frontline-training-longimage
```

也可以放到当前项目的 `.cursor/skills/frontline-training-longimage/`。

## 怎么用

最短路径：

1. 打开 Cursor 对话
2. 丢入 APP 截图
3. 输入：`按 frontline-training-longimage 生成一线操作培训长图`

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
