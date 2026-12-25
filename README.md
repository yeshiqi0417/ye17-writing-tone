# 叶十七 · 文风规范（ye17-writing-tone）

<p align="center">
  <img src="./assets/readme/hero.svg" width="100%" alt="ye17-writing-tone：让叶十七的成稿保持真实、平实、完整和易读">
</p>

为叶十七的中文和英文成稿提供一套可执行的写作规范：自然、易读、通顺、清楚，同时守住事实边界。适用于文章、口播、演讲稿、PPT 文案、网站与产品介绍、个人简介、公众号和社交帖子。规则有明确倾向，但不会要求所有内容套用同一种结构。

本仓库是 [oil-oil/oil-tone](https://github.com/oil-oil/oil-tone)（作者 oil-oil，MIT License）的 fork 品牌版：沿用上游的文风规则和检查脚本，改为叶十七（ye17）的触发名、身份说明、安装方式与维护说明。

- 上游项目：<https://github.com/oil-oil/oil-tone>
- 上游作者：oil-oil
- 许可证：MIT，见 `LICENSE`（原样保留）
- 本仓库改动：见 `NOTICE.md`

## 修改效果

| 常见写法 | ye17-writing-tone 的处理 |
| --- | --- |
| `主流 AI Coding Agent：先选工作方式` | `主流 AI Coding Agent 的工作方式` |
| `单文件 HTML 的结构：简单，但不随意` | `单文件 HTML 的基本结构` |
| `先把流程搞顺` | 说明需要检查、修改或确认的具体对象 |
| `真正重要的是，我们理解了工具的边界` | 内容说明完成后直接结束 |

这些修改不是为了把句子统一改短，而是删除材料没有支持的态度、节奏和升华，让标题与正文继续提供有效信息。

## 它会检查什么

- 事实是否来自现有材料，整理访谈或口述底稿时是否守住封闭事实源，第一人称内容是否有依据。
- 面向读者时，是否根据情况自然使用“我们”或“大家”。
- 动词和对象是否准确，是否用日常自然表达替代装腔词、伪造短视频俚语、绕弯比喻、过度拟人和 `搞顺`、`跑起来` 等含糊动作。
- 句子语法、因果关系和操作过程是否完整，是否消除了英文直译腔、README 书面翻译腔和高频 `不是 A，而是 B` 模板对仗句式。
- “的”“了”等虚词是否为了压缩或显得书面而被删掉；在口播、演讲、聊天体与社交帖子等需要“人味”的场景里，是否适度自然落位“呢”“嘛”“吧”，同时避免刻意堆砌。
- 段落呼吸、章节递进与列表结构是否清晰：是否控制自然段长度、合并同义重复与相邻句复述、避免跨节重复。
- 标题是否直接说明内容，而不是写冒号长句或自行制造文案感。
- 局部删改后是否从头通读核查，避免叠词病句、问答逻辑答反、主语错位与前后口径不一致。
- 是否出现空评价垫句、自我标榜、空壳问答、复盘故事模板、公文连词、公关委婉词、高频“确实 / 挺……的”克制型 AI 腔、夸张推销与绝对判断、模糊归因、聊天残留和通用乐观结尾等常见 AI 表达。

具体规则以 [`skills/ye17-writing-tone/SKILL.md`](skills/ye17-writing-tone/SKILL.md) 为准。

## 安装

仓库里的 Skill 位于 `skills/ye17-writing-tone/`。

**WorkBuddy**：用目录联接把技能目录接到 `~/.workbuddy/skills/ye17-writing-tone`，以后同步上游后自动生效：

```powershell
New-Item -ItemType Junction -Path "$env:USERPROFILE\.workbuddy\skills\ye17-writing-tone" `
  -Target "D:\叶十七的AI工作台\ye17-skills\ye17-writing-tone\skills\ye17-writing-tone"
```

**Codex**：

```bash
cp -R ./skills/ye17-writing-tone "${CODEX_HOME:-$HOME/.codex}/skills/ye17-writing-tone"
```

也可以手动克隆本仓库后把 `skills/ye17-writing-tone/` 复制到宿主的 skills 目录。安装后在下一轮任务里用 `$ye17-writing-tone` 调用。

## 使用

```text
使用 $ye17-writing-tone，把这份产品介绍改成可以直接发布的中文成稿。
```

```text
使用 $ye17-writing-tone，检查这份 PPT 文案。保留技术细节，删除空泛标题和总结。
```

```text
使用 $ye17-writing-tone，按照我的材料写一篇博客。不要编造个人经历。
```

## 脚本检查

Skill 附带一个只使用 Python 标准库的检查脚本。它会用 `WARN` 提示值得复核的空泛或重复表达，不替你决定是否改写：

```bash
python "D:/叶十七的AI工作台/ye17-skills/ye17-writing-tone/skills/ye17-writing-tone/scripts/tone_lint.py" draft.md
```

自检脚本本身：

```bash
python "D:/叶十七的AI工作台/ye17-skills/ye17-writing-tone/skills/ye17-writing-tone/scripts/tone_lint.py" --self-test
```

表达自然且意思准确时可以保留。没有提示也不代表文章自然易读；脚本不能判断事实是否可靠，也不能代替通读和朗读检查。

## 配置、依赖与使用边界

文风规范不需要外部账号或 API Key；可选的检查脚本只使用 Python 标准库。支持能够读取 Markdown Skill 的 Agent。

文风规则不提供事实依据；未确认经历不能写成事实。来源数值与计算矛盾时先核对，不因保留原文而延续错误。

## 目录结构

```text
ye17-writing-tone/
├── README.md
├── NOTICE.md
├── LICENSE                 # 上游 MIT 许可证（原样保留）
├── sync-upstream.bat       # 一键同步上游并 rebase ye17
├── assets/readme/hero.svg
└── skills/
    └── ye17-writing-tone/
        ├── SKILL.md
        ├── agents/openai.yaml
        └── scripts/tone_lint.py
```

## 分支模型

| 分支 | 内容 | 说明 |
| --- | --- | --- |
| `main` | 上游镜像 | 只做 fast-forward，不做任何品牌改动 |
| `ye17`（默认分支） | 叶十七品牌线 | 改名、身份说明与文档改造都在这里 |

同步上游更新：双击仓库根目录的 `sync-upstream.bat`，或手动执行：

```bash
git fetch upstream
git switch main && git merge --ff-only upstream/main && git push origin main
git switch ye17 && git rebase main
git push --force-with-lease origin ye17
```

> 默认分支改为 `ye17` 后，不要用 GitHub 网页的 **Sync fork** 按钮，避免上游直接合进品牌分支；统一走 `sync-upstream.bat`。

## 贡献

如果你发现一类稳定出现的 AI 文案问题，可以提交 Issue 或 PR。请同时提供：原句、问题在哪里、更自然准确的改法，以及这条规则适用和不适用的情况。

## 致谢与许可

- 上游项目：[oil-oil/oil-tone](https://github.com/oil-oil/oil-tone)（作者 oil-oil）
- 原 `LICENSE` 原样保留；文风规则与检查脚本沿用上游，品牌化改造与新增文档归叶十七（ye17）所有，详见 `NOTICE.md`。
