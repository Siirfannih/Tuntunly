# Tuntunly

**The work behind your best work.**

> **Not a software tool. Not a course. Not locked to a single engine or model.**
> Tuntunly is an open creative workflow that turns your AI coding agent into a disciplined co-editor for motion graphics, editorial videos, and visual design.
> **Start with your agent. Your subscription. Your workflow.**

![Tuntunly Flat 2D Co-Editor Mascot System](./brand/tuntunly-mascot-sheet.png)

---

## Why Tuntunly Exists

AI can already generate motion graphics and designs in minutes. The hard part was never speed — **it is direction.**

Without a structured workflow, AI guesses the layout, the pacing, the transitions, and the sound. You end up spending more time fixing erratic output than creating.

Tuntunly puts you back in the director's chair:
- **You bring** the idea, the taste, and the final call.
- **Your AI agent** (Claude Code, Codex, Gemini, Qwen, Cursor, or any markdown-aware agent) runs a repeatable four-step production loop behind every frame.

---

## The 4-Step Workflow

| Step | Role Buddy | What Happens |
|---|---|---|
| **01 · Plan** | `Plan` (`#7B5CE1`) | Locks the brand profile (`BRAND.md` + `EDITING.md`), structures the script, and maps a 10-column critic storyboard + `TYPE-TEST` + `TRANSITION-SHEET` before writing a line of render code. |
| **02 · Research** | `Research` (`#7EBB3C`) | Queries proven motion mechanics from the **Cookbook** (`claude/motion-graphic/cookbook/`), extracts real reference measurements, and selects verified audio/visual cues. |
| **03 · Build** | `Build` (`#E85D2A`) | Assembles scenes using deterministic Remotion primitives (`ae-primitives/` + `Papan` 2D virtual camera) or `vibedesign` HTML/CSS/SVG layouts — zero generic AI slop. |
| **04 · Review** | `Review` (`#141414`) | Runs automated pre-render & post-render quality gates (`profil_cek.py`, `resep_check.py`, `cek_komposisi.py`, `frame_audit.py`, `audio_phone.py`) before anything ships. |

---

## What's Inside

```text
tuntunly/
├── AGENTS.md                        # Model-agnostic entry point for any AI coding agent
├── brand/                           # Tuntunly brand lock, flat 2D SVG mascot system & launch script
│   ├── BRAND.md & EDITING.md
│   ├── TuntunlyBuddy.tsx            # 4 workflow roles × 8 expressive flat 2D states
│   └── tuntunly-mascot-sheet.png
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
├── tools/                           # Cookbook validator, repo indexer, and sync utilities
└── examples/                        # Guide to setting up your own brand & project workspace
```

---

## Quick Start (Use With Your Existing Agent)

### 1. Clone the repository

```bash
git clone https://github.com/Siirfannih/Tuntunly.git
cd Tuntunly
```

*(Optional)* Initialize upstream reference submodules (`remotion-dev/skills`, `obra/superpowers`, `earshot`, `gsap-skills`, `anti-slop`, `awesome-design-md`):

```bash
git submodule update --init --recursive
```

### 2. Install Python dependencies (for automated gates & tools)

Requires Python 3.10+ and `ffmpeg` in your `PATH`:

```bash
python3 -m pip install -r requirements.txt
python3 -m playwright install chromium
```

### 3. Verify the cookbook & brand lock example

```bash
python3 tools/cookbook.py cek
python3 claude/motion-graphic/scripts/juri/profil_cek.py brand
```

### 4. Point your AI coding agent to `AGENTS.md`

Open this folder in **Claude Code**, **Codex**, **Gemini**, **Qwen**, or **Cursor**, and ask your agent to read `AGENTS.md` and `examples/README.md` before starting your next video or carousel project.

---

## License & Commercial Use

Original Tuntunly files (`claude/`, `brand/`, `tools/`, `examples/`, and repository documentation) are licensed under the **[PolyForm Noncommercial License 1.0.0](./LICENSE)** — Copyright (c) 2026 Irfan Kusuma Putra / Tuntunly.

- **Allowed:** Clone, study, test, experiment, build personal/non-commercial projects, and contribute improvements via Pull Requests (see [`CONTRIBUTING.md`](./CONTRIBUTING.md)).
- **Not allowed without a commercial license:** Selling Tuntunly as a product/SaaS, reselling its skills/cookbook, or using it for commercial agency/client production without written permission.

For commercial licensing inquiries, reach out via `@siirfannih` or open a discussion on GitHub.

Third-party submodules under `external/` and inspirations remain under their respective open-source licenses — see [`THIRD_PARTY_NOTICES.md`](./THIRD_PARTY_NOTICES.md).
