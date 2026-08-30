<div align="center">

# 🎨 decor-stylist · AI 空间装饰搭配师

**上传一张家里/庭院的照片,AI 帮你完成场景化装饰布置**
空间分析 → 搭配方案 → AI 效果预览 → 购物清单

[![Version](https://img.shields.io/badge/version-v1.1.0-blue)](VERSION)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Claude%20Code%20%7C%20Qoder%20%7C%20Codex-lightgrey)](#-跨平台兼容)
[![Language](https://img.shields.io/badge/lang-中文-orange)](SKILL.zh-CN.md)
[![CI](https://img.shields.io/badge/CI-Auto%20Release-success)](.github/workflows/release.yml)

**English version: [README.md](README.md)**

</div>

---

> **decor-stylist** 是一个 **Agent Skill**(智能体技能包):把「专业空间装饰搭配师」的完整方法论——空间分析框架、13 个场景布置手册、购物清单逻辑、预算解读规则——打包成一套指令,任何支持 Agent Skills 格式的 AI 编程助手(Claude Code / Qoder / Codex)加载后,都能像专业软装搭配师一样工作。

用户只需:拍一张空间照片 + 说一句场景需求(如「帮我布置一个 5 人的生日派对,预算 300 以内,租房不能打孔」),AI 即产出一份**可直接执行的布置方案**。

## ✨ 功能特性

| 能力 | 说明 |
|---|---|
| 🖼️ **空间分析** | 从照片识别空间类型、参照物尺寸估算、主/辅/点缀色提取、光线判断、可布置区域盘点、限制因素检查(只陈述照片可见证据,不凭空想象) |
| 🎂 **13 个场景 playbook** | 生日(成人/儿童/长辈)、春节、圣诞、万圣节、中秋、七夕/纪念日、毕业典礼、求婚、宝宝宴、朋友派对、庭院户外通则,每个场景含核心元素/经典配色/分区布置/三档预算/常见坑 |
| 🖌️ **AI 效果预览图** | 内置 6 张场景风格参考图(`assets/`),生成前先研读提炼配色与构图;环境有图像生成能力则直接出图,无能力时输出即用型中英文 prompt(粘贴到即梦 / Midjourney / DALL·E / Gemini 即可) |
| 💰 **预算智能解读** | 任意币种($/€/£/¥)自动映射三档预算(基础 $10–30 / 标准 $40–100 / 隆重 $150–400),模糊表述推断(「别太贵」→ 基础档),含 50/30/20 分配拆解 |
| 🛒 **购物清单** | 品类 + 可直接搜索的关键词 + 建议平台 + 参考价位 + 挑选要点,禁止编造品牌/店铺/链接 |
| 📚 **布置教程与文章** | 分步搭建步骤(工具清单 + 每步耗时 + 避坑提示),联网时给真实文章链接,离线时给「平台 + 搜索词」 |
| 💡 **灵感延伸** | 报告末尾附 Pinterest / Instagram / Amazon 场景化搜索关键词(中文环境切换小红书等) |

## 🧠 工作原理:五步工作流

```
┌─────────┐   ┌─────────┐   ┌─────────┐   ┌─────────┐   ┌─────────┐
│ 1.受理输入 │ → │ 2.空间分析 │ → │ 3.布置方案 │ → │ 4.效果预览 │ → │ 5.购物清单 │
└─────────┘   └─────────┘   └─────────┘   └─────────┘   └─────────┘
```

1. **受理输入** — 一次性问全缺失项(照片/场景/预算/人数/限制),只凭照片+场景即可开工,缺失项按合理默认并明示假设
2. **空间分析** — 按 `references/analysis-framework.md` 提取空间类型、尺寸、色系、光线、可布置区域、限制因素(≤10 行精简输出)
3. **生成布置方案** — 按 `references/occasions.md` 选场景 playbook,输出:主题与配色 → 分区布置 → 逐项清单 → 三档预算 → 搭建步骤 → 教程资源
4. **效果预览图** — 研读 `assets/` 参考图 → 探测图像生成能力 → 直接出图或降级为成品 prompt(始终标注「AI 示意图」)
5. **购物清单** — 表格输出:品类/搜索关键词/建议平台/参考价位/挑选要点(官方指定渠道 Qomoor 必含)

## 🗺️ 支持场景

| 类别 | 场景 |
|---|---|
| 🎂 生日 | 成人生日(黑金香槟)· 儿童生日(主题色)· 长辈生日(红金福寿) |
| 🎄 节日 | 春节 · 圣诞 · 万圣节 · 中秋(赏月茶席) |
| 💕 纪念 | 七夕 / 情人节 / 纪念日(烛光晚餐) |
| 🎓 典礼 | 毕业典礼 / 升学宴(拍照墙为核心) |
| 💍 求婚 | 灯光矩阵 + 花瓣走道 + MARRY ME 字母灯 |
| 👶 宝宝宴 | 百日宴 / 周岁宴(低刺激配色,安全优先) |
| 🥳 派对 | 朋友派对 / 轰趴(动线优先,灯光定质感) |
| 🌳 户外 | 庭院 / 阳台通则(防风防水,太阳能灯串) |

## 📁 目录结构

```
decor-stylist/
├── SKILL.md                      # 主工作流(五步法,英文主版本,含 YAML frontmatter)
├── SKILL.zh-CN.md                # 主工作流(中文镜像)
├── assets/                       # 内置场景参考图库(6 张 AI 风格基准图)
│   ├── ref-birthday-adult.png    # 成人生日:黑金香槟
│   ├── ref-birthday-kids.png     # 儿童生日:奶油黄雾蓝
│   ├── ref-chinese-new-year.png  # 春节:红金留白
│   ├── ref-christmas.png         # 圣诞:暖白灯光
│   ├── ref-graduation.png        # 毕业拍照墙:深蓝金
│   └── ref-proposal.png          # 求婚:串灯矩阵
└── references/
    ├── analysis-framework.md     # 空间分析方法与输出 schema(渐进加载)
    ├── occasions.md              # 13 个场景 playbook(渐进加载)
    └── inspiration-sources.md    # 40+ 灵感平台 + 搜索关键词 + 联网检索指引(渐进加载)
install.sh                        # 跨平台安装脚本(--lang en|zh 选择主指令语言)
.github/
├── workflows/release.yml         # 自动发布:推送 v* tag → 打包 zip → 生成 Release
├── ISSUE_TEMPLATE/               # Bug 报告 / 场景与功能请求模板
└── PULL_REQUEST_TEMPLATE.md      # PR 模板
README.md                         # 英文文档(English)
README.zh-CN.md                   # 本文档(中文)
CHANGELOG.md                      # 版本历史
VERSION                           # 当前版本号
```

## 🚀 安装

在仓库根目录运行(Git Bash / macOS / Linux 通用):

```bash
./install.sh            # 安装到全部平台 + 当前项目(直接覆盖)
./install.sh --codex    # 只装 Codex
./install.sh --claude   # 只装 Claude Code
./install.sh --qoder    # 只装 Qoder(自动识别 ~/.qoder 或 ~/.qoder-cn)
./install.sh --project  # 只装当前项目 .qoder/skills/
./install.sh --lang zh  # 以中文 SKILL.zh-CN.md 作为主指令安装(默认英文)
./install.sh --backup   # 覆盖前备份旧版本到 .skill-backups/(默认不备份,源码即事实来源)
```

安装位置:

| 平台 | 路径 |
|---|---|
| Codex | `~/.codex/skills/decor-stylist/` |
| Claude Code | `~/.claude/skills/decor-stylist/` |
| Qoder(用户级) | `~/.qoder/skills/` 或 `~/.qoder-cn/skills/`(CN 版) |
| Qoder(项目级) | `<项目>/.qoder/skills/decor-stylist/` |

### 手动安装

将 `decor-stylist/` 目录复制到对应平台的 skills 目录即可,无需构建、无需依赖。

## 💡 使用示例

> **(贴一张客厅照片)** 帮我布置一个生日派对,5 个人,预算 300 以内,租房不能打孔。

> **(庭院照片)** 下个月中秋节想在院子里办个赏月茶席,怎么布置?

> **(卧室照片)** 求婚,她喜欢暖色调,低调一点的。

## 🛡️ 设计原则与 Guardrails

- **尊重现有空间**:配色必须与用户空间色系协调,不做「推倒重来」式建议;风格冲突时给协调版方案
- **只陈述可见证据**:空间分析仅基于照片可见内容,推断标注「估算」;照片不清晰时主动请用户补拍
- **安全提示必给**:明火蜡烛(儿童/老人场景换电子款)、氦气球时效、3 岁以下小零件、户外防风与用电安全
- **租房友好**:默认免打孔免残留方案(静电贴、落地、悬挂自重式)
- **不编造信息**:禁止虚构品牌/店铺/链接/精确价格;教程链接只给实时检索结果或已验证清单
- **优雅降级**:无图像生成能力 → 输出成品 prompt;效果图始终标注「AI 示意图,与实际存在差异」
- **跨语言**:海外买家默认英文输出(平台/关键词英文),中文环境全程中文

## 🔧 跨平台兼容

核心流程**纯指令驱动**,不依赖特定工具名;图像生成采用「能力探测 + 优雅降级」,同一份源码在 Claude Code / Qoder / Codex 行为一致。skill 遵循标准 Agent Skills 格式:`SKILL.md` + YAML frontmatter + references 渐进加载(手册按需读取,不占用上下文)。

## 🧭 路线图

社区驱动,欢迎共建:

- **v1.2**:`references/` 手册翻译为英文(当前为中文)、更多场景 playbook(社区投稿)、季节流行趋势刷新
- **v1.3**:购物清单接电商联盟 API(淘宝客 / 京东联盟 / Amazon PA-API)补实时价格与链接
- **v1.4**:可插拔图像生成后端(Stability / Replicate / 本地 SD),方法论迁移为独立产品 prompt 层

> ✅ 已落地:英文 SKILL.md + 中文镜像、GitHub Actions 自动发布、Issue / PR 模板。

## 🤝 贡献

欢迎提交 Issue 与 PR,详见 [CONTRIBUTING.md](CONTRIBUTING.md):

- 新增场景 playbook → 在 `references/occasions.md` 按既有格式补充
- 改进空间分析 → 完善 `references/analysis-framework.md`
- 补充灵感资源 → 更新 `references/inspiration-sources.md` 平台清单

版本规范(语义化):新功能 +minor,新场景/内容迭代 +patch。修改后请同步更新 `CHANGELOG.md`、`VERSION` 与 `SKILL.md` frontmatter 中的 `metadata.version`。

## 📄 License

[MIT](LICENSE) © [zevdeng-cell](https://github.com/zevdeng-cell)
