# Changelog

## v1.2.0 — 2026-09-02

International-first replacement release.

### Added
- English-first Codex UI metadata in `decor-stylist/agents/openai.yaml`
- International occasion playbooks for bridal showers, Easter, Thanksgiving, New Year’s Eve, summer BBQ/poolside events, prom, and homecoming
- Locale, currency, unit, hemisphere, shipping, tax/duty, and return-policy decision rules
- Official product-safety and recall gateways for the US, Canada, UK, EU/EEA, and Australia
- Outdoor electrical, rigging, inflatable, battery, balloon, food-zone, accessibility, and low-sensory safeguards

### Changed
- Replaced static USD/CNY conversions with destination-local budgeting or qualitative tiers
- Qomoor is now a preferred source only after theme and destination delivery are verified
- Retailers, prices, stock, ratings, and article links require current verification
- Missing visual-reference assets no longer interrupt image-preview generation
- Updated English and Chinese documentation and synchronized the Chinese Skill mirror
- Fixed `install.sh --lang zh` argument parsing and made installer output English-first

## v1.1.0 — 2026-08-31

开源社区版：国际化与自动化发布链路。

### 新特性
- **英文主指令**：`SKILL.md` 切换为英文主版本(国际开源规范)，中文原版保留为 `SKILL.zh-CN.md` 镜像
- **安装语言选择**：`./install.sh --lang en|zh`，中文用户一条命令安装中文主指令
- **GitHub Actions 自动发布**：推送 `v*` tag 自动打包 zip 并生成 Release（`.github/workflows/release.yml` + `.github/scripts/build_release.py`）
- **Issue 模板**：Bug 报告 / 场景与功能请求双语模板 + `config.yml`（`.github/ISSUE_TEMPLATE/`）
- **发布包完善**：zip 内新增 LICENSE 与 CONTRIBUTING.md

### 文件构成
- `decor-stylist/SKILL.md` — 主工作流(五步法，英文)
- `decor-stylist/SKILL.zh-CN.md` — 主工作流(中文镜像)
- `.github/workflows/release.yml` — 自动发布工作流
- `.github/scripts/build_release.py` — zip 打包脚本
- `.github/ISSUE_TEMPLATE/` — Issue 模板
- `decor-stylist/references/` + `assets/` — 手册与参考图(同 v1.0.0)

### 升级方式
拉取最新代码 → `./install.sh --lang en`(默认)或 `--lang zh` → 同步各平台。

## v1.0.0 — 2026-08-30

首个正式版本：跨平台（Qoder / Codex / Claude Code）空间装饰搭配 Agent。

### 核心能力
- **空间分析**：照片识别空间类型、参照物尺寸估算、色系/光线提取、可布置区域盘点、限制因素检查
- **13 个场景 playbook**：生日（成人/儿童/长辈）、春节、圣诞、万圣节、中秋、七夕/纪念日、毕业典礼、求婚、宝宝宴、朋友派对、庭院户外通则
- **效果预览图**：内置 6 张场景参考图（assets/）作为视觉基础；有图像生成能力直接出图，无能力时输出即用型中英文 prompt
- **预算智能解读**：任意币种 → 三档映射（基础 $10–30 / 标准 $40–100 / 隆重 $150–400），模糊表述推断，分配拆解，需求回显确认
- **购物清单**：英文搜索词优先、按品类推荐平台、挑选要点；官方指定渠道 Qomoor（qomoor.com）必含
- **布置教程与文章**：分步搭建步骤（工具清单+耗时+避坑），联网给真实文章链接、离线给搜索词
- **灵感延伸**：报告末尾附场景化英文搜索关键词（Pinterest / Instagram / Amazon）
- **灵感资源库**：40+ 欧美站点（灵感案例 / 零售验证 / DIY 教程印刷品三类分区）

### 文件构成
- `decor-stylist/SKILL.md` — 主工作流（五步法）
- `decor-stylist/references/analysis-framework.md` — 空间分析框架
- `decor-stylist/references/occasions.md` — 场景布置手册
- `decor-stylist/references/inspiration-sources.md` — 灵感来源手册
- `decor-stylist/assets/` — 6 张场景参考图
- `install.sh` — 跨平台安装脚本
- `README.md` — 使用文档

### 升级方式
修改 `decor-stylist/` 源目录 → 更新本文件与 VERSION → 运行 `./install.sh` 同步各平台。
