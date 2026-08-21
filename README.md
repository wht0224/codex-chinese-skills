# Codex 中文 Skills 包 🇨🇳

为 [OpenAI Codex CLI](https://github.com/openai/codex) 打造的中文技能包，让 Codex 输出更符合中文开发者习惯：中文 commit message、中文代码评审、中文技术文档。

> Codex 支持通过 `.codex/skills/<名字>/SKILL.md` 扩展能力（官方机制），本仓库即一组开箱即用的中文 skill，clone 或一键安装即可生效。

## 包含的 Skills

| Skill | 作用 | 触发场景 |
|---|---|---|
| **zh-commit-message** | 生成符合 Conventional Commits 规范的中文 commit message | `帮我提交代码`、`写个 commit message` |
| **zh-code-review** | 用中文进行结构化代码评审（P0/P1/P2 分级 + 文件行号） | `review 一下代码`、`审查这个 PR` |
| **zh-tech-writer** | 中文技术写作/翻译，遵循中文排版规范 | `写个 README`、`翻译成中文`、`优化这篇技术文章` |

## 安装

### 一键安装（推荐）

```bash
# macOS / Linux
curl -fsSL https://raw.githubusercontent.com/<你的用户名>/codex-chinese-skills/main/install.sh | sh

# Windows (PowerShell)
irm https://raw.githubusercontent.com/<你的用户名>/codex-chinese-skills/main/install.ps1 | iex
```

### 手动安装

```bash
git clone https://github.com/<你的用户名>/codex-chinese-skills.git

# 用户级安装（所有项目可用）
cp -r codex-chinese-skills/.codex/skills/* ~/.codex/skills/

# 或项目级安装（仅当前项目可用）
cp -r codex-chinese-skills/.codex/skills/* <你的项目>/.codex/skills/
```

Windows 手动安装：把 `.codex/skills/` 下的每个目录复制到 `%USERPROFILE%\.codex\skills\` 即可。

安装后重启 Codex（或新开会话），skills 自动生效。

## 使用示例

```
# 提交代码（自动生成中文 commit message）
你：把改动提交一下
Codex：zh-commit-message 技能已加载，正在检查 git status……

# 中文代码评审
你：帮我 review 一下最近的改动
Codex：zh-code-review 技能已加载，正在分析 diff……

# 写中文文档
你：给这个项目写个中文 README
Codex：zh-tech-writer 技能已加载……
```

## 目录结构

```
codex-chinese-skills/
├── README.md               # 本文件
├── install.sh              # macOS/Linux 一键安装
├── install.ps1             # Windows 一键安装
├── LICENSE
└── .codex/
    └── skills/
        ├── zh-commit-message/SKILL.md
        ├── zh-code-review/SKILL.md
        └── zh-tech-writer/SKILL.md
```

## 贡献新 Skill

1. 在 `.codex/skills/` 下新建目录 `你的-skill-名/SKILL.md`。
2. SKILL.md 头部为 frontmatter，`name` 是技能名，`description` 写清楚**何时触发**（LLM 依据它匹配技能，务必写清触发场景）：
   ```markdown
   ---
   name: your-skill
   description: 技能作用。当用户……时使用。
   ---

   # 技能标题
   具体指令……
   ```
3. 可选子目录：`references/`（参考资料）、`scripts/`（辅助脚本）、`agents/`（子代理定义）。
4. 提交 PR，欢迎任何高质量中文 skill。

## 说明

- 本仓库与 OpenAI 官方无隶属关系，是社区开源项目。
- Skills 是官方支持的扩展机制（详见 [Codex 官方文档](https://developers.openai.com/codex/skills)）。
- 遵循 [MIT License](./LICENSE)。
