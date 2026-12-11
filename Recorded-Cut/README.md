# GitHub Copilot: Wherever You Build | Recorded cut (work in progress)

These are live re-recordings that follow the approved master's format shot for shot (`Latest/Narrated.mp4` at 6118cda). They show the real system pointer, captured by FFmpeg x11grab with `-draw_mouse 1`. No pointer is drawn or composited, and no frames from the approved master are reused in these scenes. Pointer moves use `tools/ptr.py` (eased, curved, 120 Hz XTest, logged).

**Status: partial. There is no full 60-second Narrated.mp4 yet.** Three recorded scene clips are ready, and each has a side-by-side comparison against the master. `Latest/` and `Cursor-Recut/` are untouched.

## Setup used to match the master

- **Framing:** the IntelliJ client area is placed at the master's window rectangle (24,66, 1864x950 at 1080p) on the master's background colour (#050b10).
- **Text size:** IntelliJ is recorded at 4K with Zoom IDE raised until the editor line pitch matches the master's (about 30 px per line at 1080p). The Copilot app is recorded full screen at 150% zoom, which matches the master's text width to within about 6%.
- **Demo content:** the Trail Store demo files were rewritten to the master's on-screen content (Trail Rain Jacket, $79, Show details, stock-badge CSS). The master's Fusion prompt was typed live.

## Scenes

| Clip | Master time | Take | Beats |
|---|---|---|---|
| `Scenes/02-Fusion.mp4` (330 frames) | 6.000-17.000 s | raw5/F7 | Pointer arrives on the model picker at 6.87 s. The menu opens, with the "Copilot Fusion Org default · 30% off" badge and the 1.47x picker zoom. The pointer is on Standard from 7.98 s, and the menu closes at about 8.3 s. The prompt is typed and sent. The inline diff (shipping-note line, Keep All / Undo All, 2 Files Changed +2 -0) is shown from 12.5 s, and the take ends on the finished response with Keep All |
| `Scenes/03-Automations-dialog.mp4` (162 frames) | 17.000-22.400 s | raw5/C8 | New automation dialog at the master's large size. The Trigger options are open from 18.4 s, with Weekly hovered at 19.9 s and chosen at 20.7 s (Time of day and Day of week appear). The instructions are typed by 22.4 s |
| `Scenes/04b-Copilot-app.mp4` (120 frames) | 28.700-32.700 s | raw5/A7 | Copilot app full frame on "Keyboard checks for product details", sidebar collapsed. The pointer clicks the sidebar toggle and the sidebar is revealed at about 30.2 s (master: 29.6 s), then the pointer settles and the conversation scrolls. The pointer is still at both ends |

Side-by-side frames against the master are in `Compare/`.

## Known differences from the master

- **Fusion discount badge:** the account now shows "30% off", where the master shows "50% off".
- **Fusion layout:** while the menu is open, the pointer rests over Max on its way in, so Max lights up.
- **Fusion at 12.5 s:** the chat still shows the "Run Command" confirmation card. In the master it shows the diff summary.
- **Fusion and Customizations window chrome:** IntelliJ dialogs carry the Linux window-manager title bar, where the master shows Windows-style chrome.
- **Copilot app sidebar contents:** they differ from the master because that is what the account shows now.
- **Not recorded yet:**
  - Agent Customizations / MCP Servers (master 22.4-25.0 s).
  - IntelliJ cloud-session half of the handoff (25.0-28.7 s). IntelliJ cloud sandbox activation currently fails.
  - Eclipse in the dark theme with the ORD-9999 demo (32.7-41.73 s).
  - Assembly with the master's dissolves, opening, James's Xcode footage, the closing card and the narration.
