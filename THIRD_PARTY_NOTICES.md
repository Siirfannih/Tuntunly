# Third-Party Notices & Attributions

Tuntunly builds on top of and integrates several open-source projects and references. Original Tuntunly files (`claude/`, `brand/`, `tools/`, `examples/`, and documentation authored in this repository) are licensed under the **PolyForm Noncommercial License 1.0.0** (see [`LICENSE`](./LICENSE)).

All external repositories referenced as submodules under `external/` or credited below remain the property of their respective authors and retain their original licenses.

## Upstream Submodules (`external/`)

| Project | Repository | License | Role in Tuntunly |
|---|---|---|---|
| **Remotion Agent Skills** | `remotion-dev/skills` | See upstream repo | Remotion best-practice rules and composition guidance for agents |
| **Superpowers** | `obra/superpowers` | MIT (see upstream repo) | Agent discipline (brainstorming, planning, TDD, verification) |
| **Earshot** | `Leonxlnx/earshot` | MIT, Copyright (c) 2026 Leon Lin | Audio analysis & description CLI so agents can inspect SFX/music |
| **GSAP Skills** | `greensock/gsap-skills` | MIT, Copyright (c) 2026 GreenSock | Timeline & web animation guidance |
| **Anti-Slop** | `miqdadbadjuber/anti-slop` | See upstream repo | Generic AI pattern & visual slop avoidance |
| **Awesome Design MD** | `VoltAgent/awesome-design-md` | See upstream repo | Design system & visual language references |

## Design & Engineering Inspirations (Ideas Only · No Code Copied)

| Repository | License | What It Inspired |
|---|---|---|
| `jakubkrehel/skills` | MIT, Copyright (c) 2026 Jakub Krehel | `oklab`/`oklch` gradient interpolation & contrast checks |
| `emilkowalski/skills` | MIT, Copyright (c) 2026 Emil Kowalski | Eased multi-stop dark bands & one-lead-per-frame hierarchy |
| `pbakaus/impeccable` | Apache-2.0, Copyright 2025 Paul Bakaus | Coded slop patterns with alternatives & dominant-region discipline |
| `anthropics/skills` (`frontend-design`) | Apache-2.0 | Multi-direction exploration before locking a style |

## Runtime Dependencies

- **Remotion** (`remotion.dev`) — Programmatic React video rendering (check Remotion's own licensing terms for commercial company usage).
- **FFmpeg**, **Playwright**, **Python**, and **Faster-Whisper** — Standard open-source CLI and media processing dependencies (see [`requirements.txt`](./requirements.txt)).
