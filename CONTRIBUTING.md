# Contributing to Tuntunly

Thanks for helping build **Tuntunly** — *The work behind your best work.*

Because Tuntunly is an open creative workflow for AI coding agents, contributions that sharpen measurable quality gates, motion mechanics, and visual consistency help everyone avoid AI slop.

---

## Ways to Contribute

1. **Motion Mechanics & Cookbook Cards (`claude/motion-graphic/cookbook/`)**
   - Document specific, measurable techniques (exact easing curves, frame timings, contrast ratios, layout bounds) instead of vague adjectives.
2. **Remotion Primitives (`claude/motion-graphic/scripts/remotion/ae-primitives/`)**
   - Keep components deterministic (zero `Math.random()`, use seeded PRNG), frame-rate scalable (`fr(n, fps)`), and free of extra npm dependencies unless clearly justified.
3. **Automated Gates & Judges (`claude/motion-graphic/scripts/gate/` & `juri/`)**
   - Scripts that objectively verify readability, composition bounds, pacing, or audio balance before final render.
4. **Design & Agent Compatibility (`claude/vibedesign/`, `AGENTS.md`)**
   - Improvements that make Tuntunly work smoothly across Claude Code, Codex, Gemini, Qwen, Cursor, and other coding agents.

---

## Before Opening a Pull Request

- Keep files calm, concise, and free of hardcoded personal paths or API secrets.
- Include reproduction steps or a rendered test frame/output when changing motion primitives or visual gates.
- Run repository checks where applicable (e.g., `python3 tools/cookbook.py cek`, `python3 tools/sumber_cek.py`).

---

## Contributor License Agreement (CLA)

By submitting a Pull Request or other contribution to this repository, you agree that:

1. Your contribution is your original work (or you have the right to submit it under these terms).
2. You grant **Irfan Kusuma Putra / Tuntunly** a perpetual, worldwide, non-exclusive, irrevocable, royalty-free license to use, reproduce, modify, distribute, sublicense, and **relicense** your contribution as part of Tuntunly (including under commercial or future dual-licensing terms).
3. You retain public attribution and credit for your contribution in the repository history and changelog.
4. Outside of your grant to the maintainer, public distribution of this repository remains governed by [`LICENSE`](./LICENSE) (`PolyForm Noncommercial 1.0.0`).
