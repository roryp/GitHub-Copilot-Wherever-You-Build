# GitHub Copilot: Wherever You Build | Cursor recut (v2)

- **[Watch the 60-second recut](Narrated.mp4)** (1920 x 1080, 30 fps, Rory's original voiceover, same timeline as Latest)
- **[Picture-only master](Picture-Only.mp4)**
- **[Side-by-side comparison with Latest/Narrated.mp4](Compare/)**
- **[Per-frame pointer positions and displacement](Verification/pointer-displacement.csv)**

Every screen shot is a live recording of the real apps with the real system pointer captured by FFmpeg x11grab (`-draw_mouse 1`). v2 reshoots all screen takes at 3840 x 2160 with the apps at 2x UI scale, so zooms stay sharp. Every pointer move uses `tools/ptr.py`: one continuous cubic ease-in-out path with a slight curve, 0.5 to 1.1 s by distance, at 120 Hz with no instant moves, a 0.22 s settle before each click, and the pointer kept still while typing. No piece of footage is sped up in the edit. The pointer was logged at 120 Hz during every take, and `tools/smooth.py` plus `tools/jitter.py` check it frame by frame.

Zooms follow Neo's spec from the approved cut:

| Scene | Timeline | Camera |
|---|---|---|
| Opening | 0:00 to 0:06 | none (original artwork dissolving into live IntelliJ at 3.0 s) |
| Fusion | 0:06 to 0:17 | 1.42x at (0.96, 0.93): ease in 0.3 to 1.1 s, hold to 2.3 s, out by 3.0 s |
| Customizations | 0:17 to 0:25 | cuts only: New automation (Weekly), then Agent Customizations Agent, Skills, MCP Servers |
| Session continuity | 0:25 to 0:32.7 | none: IntelliJ cloud sandbox session, then the session in the GitHub Copilot app |
| Eclipse | 0:32.7 to 0:41.73 | 1.20x: ease in 2.8 to 3.8 s, hold to 8.0 s, out 8.0 to 9.0 s. Anchor nudged from (0.78, 0.49) to (1.0, 0.45) because this layout docks the Copilot pane on the right edge |
| Xcode | 0:41.73 to 0:54 | James's supplied footage with its baked-in zooms (Latest/Tiny-Clips-Project/06-Xcode.mp4) |
| Closing | 0:54 to 1:00 | original closing artwork |

To rebuild, run `render.sh` (one render script for the whole cut). `compare.sh` regenerates the verification frames and comparison sheets. Raw 4K takes and pointer logs stay on the build machine.
