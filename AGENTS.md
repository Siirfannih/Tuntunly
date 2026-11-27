# AGENTS.md · Tuntunly Agent Entry Point

Welcome to **Tuntunly** (*The work behind your best work.*).

Tuntunly is a model-agnostic creative workflow that turns your AI coding agent (Claude Code, Codex, Gemini, Qwen, Cursor, etc.) into a disciplined **co-editor** for motion graphics, editorial videos, and static social design.

## Core Principles

1. **User = Director, Agent = Co-Editor:** Never guess layout, typography, or pacing blindly. Lock the brand profile and storyboard before writing render code.
2. **4-Step Loop (`Plan → Research → Build → Review`):**
   - **Plan:** Define the brand profile (`BRAND.md` + `EDITING.md` verified by `profil_cek.py`), script, and 10-column critic storyboard.
   - **Research:** Pull proven motion mechanics from `claude/motion-graphic/cookbook/` (via `scripts/cookbook/pilih_kartu.py`) and inspect real visual/audio assets before claiming anything.
   - **Build:** Reuse existing `claude/motion-graphic/scripts/remotion/ae-primitives/` and `Papan` 2D virtual-camera patterns instead of reinventing transitions from scratch. For static graphics, follow `claude/vibedesign/DESIGN-CORE.md`.
   - **Review:** Run pre-render and post-render gates (`resep_check.py`, `cek_komposisi.py`, `frame_audit.py`, `audio_phone.py`) and visually inspect rendered stills/frames before reporting completion.
3. **Hard Visual Rules:**
   - Never fabricate 3D AI plastic images for 2D flat/editorial projects unless explicitly requested by the director.
   - Keep visual states dynamic (no static frozen frame > 2.2s in short-form editorial edits).
   - Never hardcode secrets, API keys, or local user paths inside committed project files.

## Key Directories

- `claude/motion-graphic/` — Motion direction workflow, cookbook cards, `ae-primitives/`, Remotion recipes, and QC gates/judges.
- `claude/vibedesign/` — HTML/CSS/SVG → 2× PNG static design system with automated contrast/hierarchy judges.
- `claude/script-workshop/` — Hook, script, and narrative structure workshop.
- `claude/brief-gate/` & `claude/director-pass/` — Brief validation and director review passes.
- `brand/` — Tuntunly's own brand lock (`BRAND.md`, `EDITING.md`), flat 2D mascot system (`TuntunlyBuddy.tsx`), logos, and launch script.
- `tools/` — Repo indexers, cookbook validator (`cookbook.py`), and sync utilities.
- `examples/` — Guide for setting up your own brand & project workspace.

## Quick Verification Commands

```bash
python3 tools/cookbook.py cek
python3 claude/motion-graphic/scripts/juri/profil_cek.py brand
```
