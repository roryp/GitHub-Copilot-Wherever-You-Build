# GitHub Copilot: Wherever You Build | Cursor recut (v3, reshoot with cross-dissolves)

- **[Watch the 60-second recut](Narrated.mp4)** (1920 x 1080, 30 fps, 1800 frames, Rory's original voiceover, same timeline as Latest)
- **[Picture-only master](Picture-Only.mp4)**
- **[Side-by-side comparison with Latest/Narrated.mp4](Compare/)**
- **[Contact sheet across every scene boundary](Verification/dissolve-contact-sheet.png)**
- **[Per-frame pointer positions and displacement](Verification/pointer-displacement.csv)** and **[smoothness and boundary checks](Verification/smoothness.txt)**

Every screen shot is a live recording of the real apps with the real system pointer captured by FFmpeg x11grab (`-draw_mouse 1`). No pointer is drawn, and no shot is cropped to the keyboard. All screen takes are 3840 x 2160 with the apps at 2x UI scale, so zooms stay sharp. Every pointer move uses `tools/ptr.py`: one continuous cubic ease-in-out path with a slight curve, 0.5 to 1.1 s by distance, at 120 Hz with no instant moves, a 0.22 s settle before each click, and the pointer kept still while typing. No piece of footage is sped up in the edit. The pointer was logged at 120 Hz during every take, and `tools/smooth.py` plus `tools/jitter.py` check it frame by frame.

## v3 reshoot

Rory asked for a reshoot with Neo's transition notes built into the takes: a real hold at the end of each take, the pointer still around each take's start and end, and short cross-dissolves where switching apps feels abrupt.

| Scene | Take used | Notes |
|---|---|---|
| Opening tail (3.0 to 6.0 s) | v2 take `raw3/C` kept | Not reshot. The pointer is still at the start; in its last ~0.06 s it begins a slow drift (about 3 px at 1080p) toward the Automations icon, and the cut to Fusion stays a hard cut as in Latest |
| Fusion (6.0 to 17.0 s) | **reshot `raw4/F5`** | Copilot Fusion with **Standard** chosen. The pointer is on the picker, still, from before the scene starts through about 8.8 s, so it is on the picker at Neo's 6.8 s beat. It reaches Standard at about 9.4 s and is on it before the menu closes (about 9.8 s). Neo's second beat (Standard at about 8.2 s) is not matched: in this take the menu is held open about 3.6 s so it can be read, and matching 8.2 s would put the picker arrival before the scene starts. Ends on the inline diff with Keep All, held, pointer still |
| Customizations (17.0 to 25.0 s) | **reshot `raw4/C4`** | New automation (Weekly), then Agent Customizations: Agent, Skills, MCP Servers. Pointer still at the start and end |
| Session continuity (25.0 to 32.7 s) | IntelliJ half: v2 take `raw3/H` kept. Copilot app half: **reshot `raw4/H4`** | The IntelliJ cloud half could not be reshot because IntelliJ cloud sandbox activation now fails ("The Cloud Sandbox session could not be loaded"). The v2 take already has the pointer still at the start and end of its used range. In H4 the pointer starts still, glides to the sidebar and holds there while the sidebar is read. "AI for dogs and drones" is not in the sidebar in H4 (nothing was deleted from the account) |
| Eclipse (32.7 to 41.73 s) | **reshot `raw4/E4`** | Question typed and sent, then the result "No status found for order Z999", held to the end with the pointer still |
| Xcode | James's supplied footage | `Latest/Tiny-Clips-Project/06-Xcode.mp4`, unchanged, no added zooms |
| Closing | original artwork | unchanged |

## Transitions

| Boundary | Frame | Time | Treatment |
|---|---|---|---|
| Opening to Fusion | 180 | 6.000 s | hard cut, as in Latest |
| Fusion to Customizations | 510 | 17.000 s | 0.40 s cross-dissolve (12 frames), centred on the boundary |
| Customizations to Handoff | 750 | 25.000 s | 0.40 s cross-dissolve (12 frames), centred on the boundary |
| Handoff to Eclipse | 981 | 32.700 s | 0.40 s cross-dissolve (12 frames), centred on the boundary |
| Eclipse to Xcode | 1252 | 41.733 s | hard cut, as in Latest: James's clip is exactly 368 frames and has no frames before its first frame, so a centred dissolve would have no incoming handle |
| Xcode to Closing | 1620 | 54.000 s | unchanged; the dissolve into the closing card is already part of James's footage |

Each dissolve takes its extra frames from handles rendered on both sides of the boundary, so every scene keeps its frame count and the total stays 1800 frames. Across all three dissolves the real pointer is still on both sides (see `Verification/smoothness.txt`), so it never travels across apps during a dissolve. Inside scenes, some cuts between pieces jump the pointer to a new still position; these are cuts within one app, not dissolves.

Zooms follow Neo's spec from the approved cut and stay locked to the nominal scene start:

| Scene | Timeline | Camera |
|---|---|---|
| Opening | 0:00 to 0:06 | none (original artwork dissolving into live IntelliJ at 3.0 s) |
| Fusion | 0:06 to 0:17 | 1.42x at (0.96, 0.93): ease in 0.3 to 1.1 s, hold to 2.3 s, out by 3.0 s |
| Customizations | 0:17 to 0:25 | cuts only: New automation (Weekly), then Agent Customizations Agent, Skills, MCP Servers |
| Session continuity | 0:25 to 0:32.7 | none: IntelliJ cloud sandbox session, then the session in the GitHub Copilot app |
| Eclipse | 0:32.7 to 0:41.73 | 1.20x: ease in 2.8 to 3.8 s, hold to 8.0 s, out 8.0 to 9.0 s. Anchor (1.0, 0.45) because this layout docks the Copilot pane on the right edge |
| Xcode | 0:41.73 to 0:54 | James's supplied footage with its baked-in zooms |
| Closing | 0:54 to 1:00 | original closing artwork |

Audio: the narration stream is copied packet for packet from `Latest/Narrated.mp4` (`-c:a copy`), so its MD5 matches Latest exactly.

To rebuild, run `render.sh` (one render script for the whole cut). `compare.sh` regenerates the verification frames and comparison sheets. `tools/shootF5.sh`, `tools/shootC4.sh`, `tools/shootH4.sh` and `tools/shootE4.sh` are the reshoot scripts, recorded with `tools/rec4.sh`. Raw 4K takes and pointer logs stay on the build machine.
