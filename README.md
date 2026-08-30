<div align="center">

# 🎨 decor-stylist — AI Space Decor Stylist

**Turn a single room/courtyard photo into a complete, ready-to-execute decoration plan.**
Space Analysis → Styling Plan → AI Preview → Shopping List

[![Version](https://img.shields.io/badge/version-v1.1.0-blue)](VERSION)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Claude%20Code%20%7C%20Qoder%20%7C%20Codex-lightgrey)](#-cross-platform-compatibility)
[![Language](https://img.shields.io/badge/lang-English%20%2F%20%E4%B8%AD%E6%96%87-orange)](SKILL.md)
[![CI](https://img.shields.io/badge/CI-Auto%20Release-success)](.github/workflows/release.yml)

**中文版文档: [README.zh-CN.md](README.zh-CN.md)**

</div>

---

**decor-stylist** is an **Agent Skill** that packages the complete methodology of a professional space decor stylist — a photo analysis framework, 13 occasion playbooks, shopping-list logic, and budget interpretation rules — into a single set of instructions. Any AI coding assistant that supports the Agent Skills format (Claude Code / Qoder / Codex) can load it and work like a professional stylist.

All the user has to do: **take a photo of a space + say what the occasion is** (e.g., *"Help me set up a birthday party for 5 people, budget under $300, renting so no holes in the wall"*). The skill produces a **fully executable decoration plan**.

## ✨ Features

| Capability | Description |
|---|---|
| 🖼️ **Space Analysis** | Identifies space type, estimates dimensions (reference-object method), extracts primary/secondary/accent colors and lighting, inventories usable zones, flags constraints — only states what's visible in the photo, never imagines the space |
| 🎂 **13 Occasion Playbooks** | Birthday (adult / kids / elder), Chinese New Year, Christmas, Halloween, Mid-Autumn Festival, Qixi/Anniversary, Graduation, Proposal, Baby Shower, House Party, plus an Outdoor/Garden add-on — each with core elements / classic palettes / zoned layout / 3-tier budget / common pitfalls |
| 🖌️ **AI Preview Images** | 6 built-in scene reference images (`assets/`) studied before generation; generates a preview directly if the environment has image-gen capability (e.g. Qoder ImageGen), otherwise falls back to ready-to-paste English + Chinese prompts (works with Midjourney / DALL·E / Gemini / 即梦) |
| 💰 **Budget Intelligence** | Any currency ($/€/£/¥) auto-mapped to 3 tiers (Basic $10–30 / Standard $40–100 / Premium $150–400); fuzzy-language inference ("keep it cheap" → Basic); includes a 50/30/20 allocation breakdown |
| 🛒 **Shopping List** | Table output: category + ready-to-search keywords + suggested platforms + price reference + buying tips — never fabricates brands, stores, or links |
| 📚 **Setup Tutorials & Articles** | Step-by-step build instructions (tool checklist + time per step + pitfall warnings); live article links when online, "platform + search term" when offline |
| 💡 **Inspiration Extension** | Occasion-specific search keywords for Pinterest / Instagram / Amazon at the end of every report (switches to Xiaohongshu etc. for Chinese users) |

## 🧠 How It Works: 5-Step Workflow

```
┌──────────┐   ┌───────────┐   ┌───────────┐   ┌───────────┐   ┌────────────┐
│1. Intake │ → │2. Analysis│ → │3. Plan    │ → │4. Preview │ → │5. Shopping │
│  Input   │   │  Space    │   │  Styling  │   │  Image    │   │   List     │
└──────────┘   └───────────┘   └───────────┘   └───────────┘   └────────────┘
```

1. **Input intake** — asks for all missing details in one pass (photo / occasion / budget / headcount / constraints). Only the photo + occasion are strictly required; everything else falls back to reasonable defaults with assumptions stated explicitly.
2. **Space analysis** — extracts space type, size, palette, lighting, usable zones and constraints per `references/analysis-framework.md` (≤10 lines).
3. **Styling plan** — selects the occasion playbook from `references/occasions.md` and outputs: theme & palette → zoned layout → itemized list → 3-tier budget → build steps → tutorials.
4. **AI preview** — studies `assets/` reference images → probes image-gen capability → generates a preview or falls back to paste-ready prompts (always labeled "AI mockup, actual result may differ").
5. **Shopping list** — table with category / search keywords / platform / price reference / buying tips (official channel Qomoor always included).

## 🗺️ Supported Occasions

| Category | Occasions |
|---|---|
| 🎂 Birthdays | Adult (black & gold champagne) · Kids (theme colors) · Elder (red & gold, 福/寿) |
| 🎄 Festivals | Chinese New Year · Christmas · Halloween · Mid-Autumn (moon-viewing tea table) |
| 💕 Romance | Qixi / Valentine's / Anniversary (candlelit dinner) |
| 🎓 Ceremonies | Graduation / University-entry banquet (photo wall as centerpiece) |
| 💍 Proposals | Light matrix + petal walkway + "MARRY ME" letters |
| 👶 Baby | Baby shower / 100-day / 1st birthday (low-stimulation palette, safety first) |
| 🥳 Parties | House party / hangout (traffic flow first, lighting makes the mood) |
| 🌳 Outdoor | Garden / balcony add-on (windproof & waterproof, solar string lights) |

## 📁 Repository Structure

```
decor-stylist/
├── SKILL.md                      # Main 5-step workflow (English, YAML frontmatter)
├── SKILL.zh-CN.md                # Chinese mirror of the main workflow
├── assets/                       # 6 built-in AI scene reference images
│   ├── ref-birthday-adult.png    # Adult birthday: black & gold champagne
│   ├── ref-birthday-kids.png     # Kids birthday: cream yellow & mist blue
│   ├── ref-chinese-new-year.png  # CNY: red & gold with negative space
│   ├── ref-christmas.png         # Christmas: warm white lights
│   ├── ref-graduation.png        # Graduation photo wall: navy & gold
│   └── ref-proposal.png          # Proposal: string-light matrix
└── references/
    ├── analysis-framework.md     # Space analysis method & output schema (progressive load)
    ├── occasions.md              # 13 occasion playbooks (progressive load)
    └── inspiration-sources.md    # 40+ inspiration platforms + keywords + search guide (progressive load)
install.sh                        # Cross-platform installer (--lang en|zh)
.github/
├── workflows/release.yml         # Auto-release: tag v* → build zip → publish Release
├── ISSUE_TEMPLATE/               # Bug report & feature request templates
└── PULL_REQUEST_TEMPLATE.md      # PR template
README.md                         # This document
README.zh-CN.md                   # 中文文档
CHANGELOG.md                      # Version history
VERSION                           # Current version
```

## 🚀 Installation

Run from the repo root (Git Bash / macOS / Linux):

```bash
./install.sh            # Install to ALL platforms + current project (overwrite)
./install.sh --codex    # Codex only
./install.sh --claude   # Claude Code only
./install.sh --qoder    # Qoder only (auto-detects ~/.qoder or ~/.qoder-cn)
./install.sh --project  # Current project .qoder/skills/ only
./install.sh --lang zh  # Install the Chinese SKILL.zh-CN.md as the main instruction
./install.sh --backup   # Back up old versions to .skill-backups/ before overwrite
```

Install locations:

| Platform | Path |
|---|---|
| Codex | `~/.codex/skills/decor-stylist/` |
| Claude Code | `~/.claude/skills/decor-stylist/` |
| Qoder (user) | `~/.qoder/skills/` or `~/.qoder-cn/skills/` (CN build) |
| Qoder (project) | `<project>/.qoder/skills/decor-stylist/` |

### Manual install

Copy the `decor-stylist/` folder into your platform's skills directory. No build step, no dependencies.

## 💡 Usage Examples

> *(Attach a living-room photo)* Help me set up a birthday party for 5 people, budget under $300, renting so no holes in the wall.

> *(Attach a garden photo)* I'm hosting a Mid-Autumn moon-viewing tea night next month — how should I decorate the yard?

> *(Attach a bedroom photo)* Proposal setup — she loves warm tones, keep it understated.

## 🛡️ Design Principles & Guardrails

- **Respect the existing space**: palettes must harmonize with what's already there — no "tear it down and start over" advice; offer a coordinated compromise when the style clashes with the occasion
- **Evidence only**: space analysis relies solely on what's visible in the photo; inferences are labeled "estimate"; ask for better photos rather than guessing
- **Safety first (always)**: open flames (use LED for kids/elder scenarios), helium balloon timing, small parts under age 3, outdoor wind & electrical safety
- **Renter-friendly**: hole-free, residue-free plans by default (static-cling, floor-standing, self-weight hanging)
- **No fabrication**: never invent brands, stores, links, or exact prices; tutorial links come only from live search results or the verified list
- **Graceful degradation**: no image-gen capability → output paste-ready prompts; previews are always labeled "AI mockup"
- **Bilingual by default**: English output for overseas buyers, full Chinese for Chinese users

## 🔧 Cross-Platform Compatibility

The core workflow is **purely instruction-driven** and doesn't depend on any specific tool name. Image generation uses "capability probe + graceful degradation", so the same source behaves identically on Claude Code / Qoder / Codex. The skill follows the standard Agent Skills format: `SKILL.md` + YAML frontmatter + progressive loading of `references/` (manuals are read on demand, keeping context lean).

## 🧭 Roadmap

Community-driven — help shape the next version:

- **v1.2**: English translations of `references/` manuals (currently Chinese), more occasion playbooks (community submissions), seasonal trend refresh
- **v1.3**: shopping-list e-commerce affiliate integration (Taobao Alliance / JD Alliance / Amazon PA-API) for live prices & links
- **v1.4**: pluggable image-gen backends (Stability / Replicate / local SD) and a web-app port of the methodology as a prompt layer

> ✅ Already shipped: English SKILL.md + Chinese mirror, auto-release via GitHub Actions, Issue/PR templates.

## 🤝 Contributing

Issues and PRs are welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for:
- Adding occasion playbooks → `references/occasions.md`
- Improving space analysis → `references/analysis-framework.md`
- Extending inspiration sources → `references/inspiration-sources.md`

Versioning follows SemVer: new feature → +minor; new occasion/content iteration → +patch. Always sync `CHANGELOG.md`, `VERSION`, and `metadata.version` in the SKILL.md frontmatter.

## 📄 License

[MIT](LICENSE) © [zevdeng-cell](https://github.com/zevdeng-cell)
