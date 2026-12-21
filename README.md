# 提示词词库

red 的游戏开发提示词词库备份。主库在 Muse Space「提示词词库」里，这里同步全部静态资源（词条数据 + 参考图本体），防 Space 数据丢失。

- `data/prompts.json`：全部词条（名称、分类、中英提示词、负面词、备注、标签、收藏、参考图引用与文件路径），原文不缩略
- `images/`：全部参考图本体，文件名即词条里的图片 ref（如 `images/style-anime.webp`、`images/yuefenpai-singer.webp`）

每次词库有改动（新课模板入库、「存词库」、编辑/删除词条或参考图）都会同步到这里。

## 同步方式

Dice 在 Space 外拉取后推送，Space 里不存任何 GitHub 凭据：

1. 调 Space 的 `listEntries` 拿全部词条，写 `data/prompts.json`
2. 调 `listImageRefs` 列出全部参考图 ref，再逐张调 `exportImage(ref)` 拿 base64 写进 `images/`（内置图和上传图都支持，一次一张）
3. 运行 `sync.sh` 提交并推送

## 恢复

Space 数据真丢了的话：词条按 `data/prompts.json` 逐条重建，参考图从 `images/` 按 ref 对应挂回，`label` 是轮播里显示的变体名（如「萌系Q版」「8-bit」）。
