<div align="center">

# Decor Stylist · AI 空间装饰搭配师

**根据真实室内、庭院照片生成可执行的派对与节日布置方案。**

[![Version](https://img.shields.io/badge/version-v1.2.0-blue)](VERSION)
[![Language](https://img.shields.io/badge/language-English%20primary-orange)](decor-stylist/SKILL.md)

[English README](README.md)

</div>

v1.2.0 以海外使用为主：会根据国家/地区调整单位、货币、拼写、季节、采购渠道、配送、税费、退换和安全资料，不再把美元价格或美国零售商当作全球默认。

## 新版能力

- 基于照片可见证据分析空间，推断必须标注。
- 支持生日、圣诞、万圣节、毕业、求婚、baby/bridal shower、Easter、Thanksgiving、New Year’s Eve、夏季 BBQ、泳池派对、Prom/Homecoming 等场景。
- 加入户外风雨、热浪、电器、配重结构、动线与撤场触发条件。
- 购物前核验目的地、到货日期、税费/关税、退换和产品适用性。
- 内置美国、加拿大、英国、欧盟/EEA、澳大利亚官方产品召回入口。
- 补充儿童、宠物、无障碍、餐饮区、电池、气球、明火、充气设施与低感官需求安全规则。
- 安装后的名称、简介和默认提示以英文为主；仍可用 `--lang zh` 安装中文主指令。

## 安装

在仓库根目录使用 Git Bash、macOS 或 Linux：

```bash
./install.sh --codex
./install.sh --claude
./install.sh --qoder
./install.sh --project
./install.sh --all
./install.sh --lang zh
./install.sh --backup
```

手动安装时，将完整的 `decor-stylist/` 文件夹复制到对应平台的 skills 目录。

## 目录

```text
decor-stylist/
├── SKILL.md                         # 英文主指令
├── SKILL.zh-CN.md                   # 中文镜像
├── agents/openai.yaml               # 英文 UI 名称、简介与默认提示
├── assets/                          # 6 张视觉参考图
└── references/
    ├── analysis-framework.md
    ├── occasions.md
    ├── international-occasion-playbooks.md
    ├── international-operations.md
    ├── safety-and-recalls.md
    └── inspiration-sources.md
```

## 发布包

推送 `v*` tag 后，GitHub Actions 会构建 `decor-stylist-vX.Y.Z.zip` 并自动发布到 GitHub Releases。

## License

[MIT](LICENSE) © [zevdeng-cell](https://github.com/zevdeng-cell)
