# Changelog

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
