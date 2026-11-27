# Tuntunly

**The work behind your best work.**

> **Not a software tool. Not a course. Not locked to a single engine.**
> Tuntunly is an open creative workflow you install straight into your AI coding agent—turning it into a disciplined co-editor for motion graphics and visual design.
> **Start with your agent. Your subscription. Your taste.**

![Tuntunly Visual World & Wordmark Spec](./brand/tuntunly-brand-v2-sheet.png)

---

## Install in 3 Commands

```bash
git clone https://github.com/Siirfannih/Tuntunly.git
cd Tuntunly
./tools/sync.sh --all   # or --claude / --codex / --gemini / --cursor
```

`tools/sync.sh` safely symlinks Tuntunly's skills into your AI coding agent (`Claude Code`, `Codex`, `Gemini / Antigravity`, or `Cursor`) and backs up any existing folders without deleting them.

Then open your repo in your agent and tell it to read [`AGENTS.md`](./AGENTS.md).

---

## Why Tuntunly Exists

AI can already generate motion graphics and designs in minutes. The hard part was never speed — **it is direction.**

Without a real workflow, AI guesses the layout, the pacing, the transitions, and the sound. You end up spending more time fixing the output than creating.

Tuntunly keeps you in the director's chair:
- **You bring** the idea, the taste, and the final call.
- **Tuntunly** handles the structure behind every frame: **Plan → Research → Build → Review**.

---

## The 4-Step Workflow

| Step | Role | What Happens |
|---|---|---|
| **01 · Plan** | `#FBE246` | Locks your brand profile (`BRAND.md` + `EDITING.md` verified by `profil_cek.py`), maps the beat script, and drafts a 10-column critic storyboard before code. |
| **02 · Research** | `#F1A748` | Queries tested motion mechanics from the **Cookbook** (`claude/motion-graphic/cookbook/`), extracts real reference ratios (`ref_spec.py`), and maps audio cues. |
| **03 · Build** | `#DE7DBA` | Builds scenes with deterministic Remotion components (`ae-primitives/` + `Papan` 2D virtual camera) or `vibedesign` HTML/CSS/SVG layouts. |
| **04 · Review** | `#0CCE4E` | Runs automated pre-render and post-render gates (`negatif_cek.py`, `kt_check.py`, `cut_check.py`, `voice_level.py`, `frame_audit.py`) before anything ships. |

---

## What's Inside

```text
Tuntunly/
├── AGENTS.md                        # Model-agnostic entry point for any AI coding agent
├── brand/                           # Reference brand lock (Geist + JetBrains Mono), wordmarks & optional 2D mascot system
│   ├── BRAND.md & EDITING.md
│   ├── LAUNCH-SCRIPT.md
│   ├── tuntunly-brand-v2-sheet.png
│   └── TuntunlyBuddy.tsx            # Optional flat 2D buddy components
├── claude/
│   ├── motion-graphic/              # Motion direction workflow, cookbook cards, ae-primitives & QC gates
│   ├── vibedesign/                  # Code-driven static design engine (HTML/CSS/SVG → 2× PNG) + 4 judges
│   ├── script-workshop/             # Hooks, narrative structure, and retention copywriting
│   ├── brief-gate/                  # Intake & brief validation
│   ├── director-pass/               # Visual & pacing critique passes
│   ├── video-reference-deconstructor/
│   ├── skill-steward/               # Automated skill evaluation & maintenance
│   ├── autopilot-prd/               # PRD / queue execution discipline
│   └── cinedance-block-library/     # Structured video-gen prompt blocking
├── tools/                           # Multi-agent sync.sh, doctor.sh, cookbook validator & utilities
└── examples/                        # Guide to setting up your own brand & project workspace
```

---

## Optional Python & Media Dependencies

For automated frame/audio quality gates (requires Python 3.10+ and `ffmpeg` in `PATH`):

```bash
python3 -m pip install -r requirements.txt
python3 -m playwright install chromium
python3 tools/cookbook.py cek
python3 claude/motion-graphic/scripts/juri/profil_cek.py brand
```

---

## License & Commercial Use

Original Tuntunly files (`claude/`, `brand/`, `tools/`, `examples/`, and repository documentation) are licensed under the **[PolyForm Noncommercial License 1.0.0](./LICENSE)** — Copyright (c) 2026 Irfan Kusuma Putra / Tuntunly.

- **Allowed:** Clone, study, test, experiment, build personal/non-commercial projects, and contribute improvements via Pull Requests (see [`CONTRIBUTING.md`](./CONTRIBUTING.md)).
- **Not allowed without a commercial license:** Selling Tuntunly as a product/SaaS, reselling its skills/cookbook, or using it for commercial agency/client production without written permission.

Third-party submodules under `external/` and inspirations remain under their respective open-source licenses — see [`THIRD_PARTY_NOTICES.md`](./THIRD_PARTY_NOTICES.md).
