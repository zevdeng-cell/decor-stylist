# 贡献指南

感谢你愿意为 decor-stylist 贡献!这是一个社区驱动的 Agent Skill 项目。

## 你能贡献什么

- **新增场景 playbook** — 在 `decor-stylist/references/occasions.md` 按既有格式补充(核心元素 / 经典配色 / 分区布置 / 三档预算 / 常见坑)
- **改进空间分析** — 完善 `decor-stylist/references/analysis-framework.md`(参照物基准、色系提取、限制因素)
- **补充灵感资源** — 更新 `decor-stylist/references/inspiration-sources.md` 的平台清单与搜索关键词
- **修复与文档** — 文案、链接、错别字、使用示例等

## 开发流程

1. Fork 本仓库并创建功能分支:`git checkout -b feat/xxx`
2. 修改 `decor-stylist/` 源目录(这是唯一事实来源)
3. 更新 `CHANGELOG.md`、`VERSION` 与 `SKILL.md` / `SKILL.zh-CN.md` frontmatter 中的 `metadata.version`(语义化版本:新功能 +minor,新场景/内容迭代 +patch)
4. 本地测试:在仓库根目录运行 `./install.sh --project` 后,在 Qoder/Claude Code/Codex 新会话中验证触发
5. 提交并推送,创建 Pull Request

## 代码规范

- SKILL.md 保持五步工作流结构,新增步骤需说明理由
- 所有用户可见输出必须中文/英文双语兼容(英文为海外买家默认)
- 禁止编造商品品牌、店铺、链接与精确价格;教程链接只给实时检索结果或已验证清单
- 安全提示(明火/氦气球/小零件/户外用电)为必给项,不可省略

## Issue 规范

- Bug 报告:说明平台(Qoder/Claude Code/Codex)、触发场景、期望与实际行为
- 场景请求:说明场景类型、期望的布置输出、可附参考图

## License

提交即表示你同意将贡献以 [MIT](LICENSE) 协议发布。
