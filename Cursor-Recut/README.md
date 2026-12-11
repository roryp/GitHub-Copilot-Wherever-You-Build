# GitHub Copilot: Wherever You Build | Cursor recut

- **[Watch the 60-second recut](Narrated.mp4)** (1920 x 1080, 30 fps, Rory's original voiceover)
- **[Picture-only master](Picture-Only.mp4)**
- **[10-second cursor reference clip](Reference/00-cursor-reference.mp4)**
- **[Side-by-side comparison with Latest/Narrated.mp4](Compare/)**

Every screen shot is a fresh, full-window recording of the real apps with the real system mouse pointer captured live (FFmpeg x11grab, `-draw_mouse 1`). No cursor is drawn or overlaid, and no shot is reframed to a keyboard. Zooms are gentle punch-ins that keep the pointer and the control being used in frame.

| Scene | Timeline | Source |
|---|---|---|
| Opening | 0:00 to 0:06 | Original title artwork (Latest), dissolving into a live IntelliJ IDEA take |
| Fusion | 0:06 to 0:17 | Live IntelliJ IDEA 2026.3.1 + GitHub Copilot 1.22.0: Copilot Fusion effort picker, prompt, inline diff, Keep All |
| Customizations | 0:17 to 0:25 | Live IntelliJ: New automation dialog (Weekly trigger), Agent Customizations from Agents to MCP Servers |
| Session continuity | 0:25 to 0:32.7 | Live IntelliJ cloud sandbox session on roryp/copilot-jetbrains-workshop, then the Trail Store keyboard-checks cloud session opened in the GitHub Copilot app 1.5.0 |
| Eclipse | 0:32.7 to 0:41.73 | Live Eclipse IDE 2026-12 + GitHub Copilot for Eclipse 0.22.1: order lookup prompt, run approval, "No status found for order Z999" |
| Xcode | 0:41.73 to 0:54 | James's supplied Xcode footage, as approved in the original cut (Latest/Tiny-Clips-Project/06-Xcode.mp4) |
| Closing | 0:54 to 1:00 | Original closing artwork (Latest) |

Rebuild with `render.sh` (single entry point; shot timings live there). `compare.sh` regenerates the verification frames and the comparison sheets. Raw takes are kept on the build machine, not in the repo.
