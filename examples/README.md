# Setting Up Your Own Project & Brand Workspace

Tuntunly separates **reusable creative workflow skills** (`claude/`) from **your own brand profiles and project renders** so your repository stays clean and easy to evolve.

## 1. Create a Brand Profile (`merek/<your-brand>/`)

Copy the brand templates from `claude/motion-graphic/templates/merek/` into your own data directory (for example `workspace/merek/acme/`):

```text
workspace/merek/acme/
├── BRAND.md          # Colors (#RRGGBB), fonts, logo paths, visual do's & don'ts
├── EDITING.md        # Card references (kiblat_kartu), pacing, camera & transition rules
└── aset/
    ├── font/         # Local font files referenced in BRAND.md
    └── logo/         # Light & dark SVG/PNG logos
```

Verify your brand profile before building:

```bash
python3 claude/motion-graphic/scripts/juri/profil_cek.py workspace/merek/acme
```

You can also inspect Tuntunly's own verified brand lock in [`../brand/`](../brand/) as a working example (`profil_cek.py brand`).

## 2. Run the 4-Step Workflow with Your AI Agent

Point your AI coding agent (Claude Code, Codex, Gemini, Qwen, Cursor) to [`../AGENTS.md`](../AGENTS.md) and give it a brief:

1. **Plan:** Generate `STORYBOARD.md` + `TYPE-TEST` + `TRANSITION-SHEET` using `claude/motion-graphic/references/storyboard.md`.
2. **Research:** Query `claude/motion-graphic/cookbook/` with `python3 tools/cookbook.py cari "<motion function>"`.
3. **Build:** Assemble scenes with `claude/motion-graphic/scripts/remotion/ae-primitives/` (for video) or `claude/vibedesign/` (for carousels/posters).
4. **Review:** Validate with `resep_check.py`, `cek_komposisi.py`, `frame_audit.py`, and `audio_phone.py` before final export.
