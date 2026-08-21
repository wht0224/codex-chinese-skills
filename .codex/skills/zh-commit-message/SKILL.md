---
name: zh-commit-message
description: 生成符合 Conventional Commits 规范的中文 commit message。当用户要求提交代码、生成/编写 commit message、写提交信息，或明确要求 commit message 使用中文时使用。
---

# 中文 Commit Message

## 目标
生成规范、简洁、信息密度高的中文 commit message，遵循 Conventional Commits 规范，便于检索、回滚和生成 changelog。

## 规范

### 格式
```
<type>(<scope>): <subject>

<body>

<footer>
```

### type（必须，使用英文枚举）
| type | 含义 |
|---|---|
| feat | 新功能 |
| fix | 修复 bug |
| docs | 仅文档变更 |
| style | 格式调整（不影响代码逻辑） |
| refactor | 重构（非新增功能、非修 bug） |
| perf | 性能优化 |
| test | 测试相关 |
| build | 构建系统/依赖变更 |
| ci | CI 配置变更 |
| chore | 杂项（构建工具、辅助变更） |
| revert | 回滚提交 |

### subject（标题行）
- 用**中文**描述，动词开头（如"修复""新增""优化""重构"），祈使语气。
- 不超过 50 个字符，不要以句号结尾。
- 说明"做了什么"，不解释"为什么"（"为什么"放 body）。
- 示例：`fix(auth): 修复 token 过期后无法自动刷新的问题`

### body（正文，可选）
- 说明**为什么**要改（动机、背景、权衡），而非机械复述代码。
- 每行不超过 100 字符，使用全角中文标点。
- 涉及破坏性变更（breaking change）时，必须写明影响与迁移方式。

### footer（可选）
- 关联 issue/PR：`Closes #123`、`Fixes #456`（保持英文关键字）。
- breaking change 标注：`BREAKING CHANGE: <说明>`。

## 执行规则
1. 先运行 `git status` 和 `git diff`（必要时 `git diff --cached`）查看实际变更，禁止凭空编造内容。
2. 多个独立变更应拆成多个 commit，每个 commit 只做一件事。
3. 若用户未指定 type，根据变更内容自行判断，并在提交前简要说明选择理由。
4. 提交时使用 `git commit -m` 写入完整 message；多行 message 用多个 `-m` 参数。
5. 除非用户明确要求，否则不要执行 `git push`。

## 示例

### 单行（简单改动）
```
fix(ui): 修复深色模式下按钮文字不可见的问题
```

### 多行（复杂改动）
```
feat(export): 支持导出为 PDF 格式

用户反馈需要可打印的报表，PDF 相比图片更易存档与转发。
复用现有渲染管线，新增 PDF 后端，打印样式单独维护。

Closes #128
```
