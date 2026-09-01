<div align="center">

# Decor Stylist

**Photo-grounded party and seasonal decor plans for homes, patios, and gardens.**

[![Version](https://img.shields.io/badge/version-v1.2.0-blue)](VERSION)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Codex%20%7C%20Claude%20Code%20%7C%20Qoder-lightgrey)](#installation)
[![Language](https://img.shields.io/badge/language-English%20primary-orange)](decor-stylist/SKILL.md)

[中文说明](README.zh-CN.md)

</div>

Decor Stylist turns a real room, patio, or garden photo into a practical decoration plan: space analysis, a coordinated visual concept, zone-by-zone placement, setup and removal instructions, an AI concept preview, and a destination-aware shopping list.

Version 1.2.0 is designed for international use. It localizes units, currency, spelling, seasonal timing, product availability, shipping checks, and safety sources instead of treating US retailers or USD pricing as globally valid.

## Highlights

- Evidence-based photo analysis with estimates clearly labeled.
- Core and international playbooks for birthdays, holidays, proposals, graduation, baby/bridal showers, Easter, Thanksgiving, New Year’s Eve, summer BBQs, poolside events, prom, and homecoming.
- Outdoor planning for wind, rain, heat, electrical products, circulation, and fallback actions.
- Country-aware sourcing with live delivery, tax/duty, return, and arrival-date checks.
- Official recall gateways for the US, Canada, UK, EU/EEA, and Australia.
- Child, pet, accessibility, food-zone, battery, balloon, flame, inflatable, and low-sensory safeguards.
- Six built-in visual references plus graceful fallback when no matching reference exists.
- English-first installed name, description, and default prompt through `agents/openai.yaml`.

## Repository layout

```text
decor-stylist/
├── SKILL.md
├── SKILL.zh-CN.md
├── agents/openai.yaml
├── assets/
│   └── 6 visual reference images
└── references/
    ├── analysis-framework.md
    ├── occasions.md
    ├── international-occasion-playbooks.md
    ├── international-operations.md
    ├── safety-and-recalls.md
    └── inspiration-sources.md
```

## Installation

Run from the repository root in Git Bash, macOS, or Linux:

```bash
./install.sh --codex
./install.sh --claude
./install.sh --qoder
./install.sh --project
./install.sh --all
./install.sh --lang zh   # optional Chinese main instructions
./install.sh --backup
```

Manual installation: copy the complete `decor-stylist/` folder to your platform’s skill directory.

| Platform | User-level path |
|---|---|
| Codex | `~/.codex/skills/decor-stylist/` |
| Claude Code | `~/.claude/skills/decor-stylist/` |
| Qoder | `~/.qoder/skills/decor-stylist/` or `~/.qoder-cn/skills/decor-stylist/` |

## Example

> Attach a patio photo: “Use $decor-stylist to plan a children’s outdoor birthday in Toronto for 12 guests, CAD 500, with a rain fallback and no wall drilling.”

The skill should return a locally appropriate plan, not a generic global shopping list. Product links, prices, delivery, and compliance claims require current verification.

## Release package

Pushing a `v*` tag runs the included GitHub Actions workflow, creates `dist/decor-stylist-vX.Y.Z.zip`, and publishes it as a GitHub Release asset.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Keep `VERSION`, `CHANGELOG.md`, both Skill entry files, and UI metadata aligned when behavior changes.

## License

[MIT](LICENSE) © [zevdeng-cell](https://github.com/zevdeng-cell)
