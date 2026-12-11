# 漫剧制片专家 · manju-producer

把小说改编成漫剧（动态漫画短剧）的全流程技能包：小说 → 标准漫剧剧本 → 视觉设定 → 图片/视频提示词 → 分镜脚本 → 本机 ComfyUI 出图出视频。每一步可修改、可确认。

这是一个通用 Agent Skill 包（`SKILL.md` 规范），可用于 TeleAgent、Claude Code 等支持 Skill 的智能体。

## 目录结构

```
manju-producer-skill/
├── SKILL.md                 # 主技能：触发条件 + 六段工作流 + 硬性规则
├── references/
│   ├── 01-novel-to-script.md    # 小说转漫剧剧本
│   ├── 02-visual-bible.md       # 短剧视觉设定
│   ├── 03-image-prompts.md      # 短剧图片提示词
│   ├── 04-storyboard.md         # 短剧分镜脚本
│   ├── 05-video-prompts.md      # 短剧视频提示词
│   └── 06-production.md         # 短剧生产执行（ComfyUI）
├── build.ps1                # 一键打包成 .skill / .zip
├── LICENSE
└── README.md
```

## 安装

### 方式一：TeleAgent 导入

1. 桌面端左侧 →「技能 · 专家 · 连接器」→「我的」→ 右上角「导入技能」
2. 选择打包好的 `manju-producer.skill`（或 `.zip`）
3. 通过安全审查后出现在「我的技能」，打开启用开关
4. 对话框输入 `@manju-producer` 即可调用

导入限制：`.zip` / `.skill` 格式，根目录必须有 `SKILL.md`，压缩包 ≤ 10MB，单文件 ≤ 1MB，文件数 ≤ 300。

### 方式二：Claude Code 等 CLI

```bash
npx skills add <你的GitHub用户名>/manju-producer-skill
```

或手动把整个文件夹复制到 `~/.claude/skills/manju-producer/`。

## 打包

```powershell
pwsh ./build.ps1
```

会在 `dist/` 生成 `manju-producer.zip` 和 `manju-producer.skill`（两者内容相同，仅扩展名不同）。

## 使用示例

- 把这个故事做成漫剧，先出剧本
- 第3集分镜拆细一点，我想看看每镜怎么拍
- 用本机 ComfyUI 把这一集的图先跑出来

## 自定义

`references/` 每份文件末尾都有「待补（你自己的方法论）」一栏，把你自己踩过的坑、惯用套路填进去，这个技能才真正是你的。

## 安全提示

`06-production.md` 里的 ComfyUI 地址、工作流文件名、模型名均为占位符。公开仓库里**不要**提交真实内网地址、API Key、个人路径。

## License

MIT