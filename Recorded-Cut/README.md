# GitHub Copilot: Wherever You Build | Recorded cut

These are live re-recordings that follow the approved master's format shot for shot (`Latest/Narrated.mp4` at 6118cda). They show the real system pointer, captured by FFmpeg x11grab with `-draw_mouse 1`. No pointer is drawn or composited, and no frames from the approved master are reused in the screen scenes. Pointer moves use `tools/ptr.py` (eased, curved, 120 Hz XTest, logged).

**`Narrated.mp4`**: 60.00 s, 1800 frames, 1920x1080 at 30 fps. The narration is stream-copied from `Latest/Narrated.mp4`; audio MD5 is 214576eb94c28055fcfba05a85525601, the same as the master. `Picture-Only.mp4` is the same picture with no audio. `render-all.sh` rebuilds both from the raw takes. `Latest/` and `Cursor-Recut/` are untouched.

## Setup used to match the master

- **Framing:** the IntelliJ client area is placed at the master's window rectangle (24,66, 1864x950 at 1080p) on the master's background colour (#050b10). The Copilot app, Agent Customizations and Eclipse are full frame, as in the master.
- **Text size:** IntelliJ is recorded at 4K with Zoom IDE raised until the editor line pitch matches the master's (about 30 px per line at 1080p). The Copilot app is recorded full screen at 150% zoom.
- **Demo content:** the Trail Store files and the Eclipse `Main.java` were rewritten to the master's on-screen content. The master's prompts were typed live. The Eclipse demo prints the master's exact output.

## Timeline

0.40 s cross-dissolves are centred on 17.0, 22.4, 25.0, 28.7 and 32.7 s. Each side is rendered with 6-frame handles, so the cut stays on the master's frame. 6.0 s and 41.733 s are hard cuts, as in the master. James's Xcode footage already dissolves into the closing card, and the closing fade is kept.

| Master time | Scene | Source |
|---|---|---|
| 0-6 s | Opening | `Tiny-Clips-Project/01-Opening.mp4` artwork, dissolving at 3.0 s into the live IntelliJ take raw3/C (as in v3) |
| 6-17 s | Fusion | raw5/F7. Pointer on the picker at 6.87 s. Menu open with the 1.47x zoom. Standard chosen before the menu closes (about 8.3 s). Prompt typed and sent. Inline diff from 12.5 s. Finished response. |
| 17-22.4 s | Automations dialog | raw5/C8. Trigger options open from 18.4 s, Weekly chosen at 20.7 s, instructions typed. |
| 22.4-25.0 s | Agent Customizations, then MCP Servers | raw5/M1. Live take of the Agent Customizations editor, opened from the Customizations control at the top of the Copilot Chat panel (IntelliJ 2026.3, Copilot 1.22.0-261). The pointer clicks MCP Servers at 23.71 s, and the full-size MCP Servers view shows from about 23.8 s. |
| 25.0-28.7 s | IntelliJ cloud-session handoff | **v3 take raw3/H** ("Setting up cloud container"). A live retry today did not work (see gaps). |
| 28.7-32.7 s | GitHub Copilot app | raw5/A7. Sidebar revealed at about 30.2 s. |
| 32.7-41.733 s | Eclipse | raw5/E8 + raw5/E9. Dark theme, chat in the bottom panel, Claude Opus 5.5, the master's prompt. Run command approved (Allow Once). The ORD-9999 output shows in the Terminal from about 37.6 s. The Chat answer ("Unknown order ORD-9999: no status found.") shows from about 38.9 s. Zoom is 1.20x at (0.78, 0.49): in over 2.8-3.8 s, held to 8.0 s, out over 8.0-9.0 s. |
| 41.733-54 s | Xcode | James's `06-Xcode.mp4`, unchanged |
| 54-60 s | Closing | `07-Closing.mp4`, unchanged |

Side-by-side frames for every scene (master on the left) are in `Compare/`.

## Known gaps

- **Handoff (25.0-28.7 s) is the v3 take, not a fresh one.** On the retry, IntelliJ stopped responding to clicks on New Session and on the session-location control, so no cloud session could be started. raw3/H is full-frame 4K, not in the master's window rectangle, so its text is smaller than the master's.
- **Fusion:** the account badge reads "30% off" (master: 50%). Max lights up briefly as the menu opens under the pointer. The "Run Command" confirmation card is still shown at 12.5 s. The final 6 frames before the 17.0 s dissolve hold the take's last frame, because the take ended at 150.0 s.
- **Agent Customizations:** the text is larger than in the master (IDE zoom). The window carries the Linux title bar. The User MCP list shows 1 server (master: 2).
- **Eclipse:** the master's editor shows `findOrderStatus` and a PromoOrderService.java tab. Ours shows the top of Main.java. Copilot ran the demo in a temp dir and switched to the Terminal tab, so the take includes a real click back to Chat (in raw5/E9). The answer wording differs from the master's.
- **Window chrome:** Linux window-manager title bars appear where the master has Windows chrome. The Copilot app sidebar contents differ from the master.
