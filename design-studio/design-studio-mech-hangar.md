# Design Studio — Mech Hangar Skin

Date: 2026-12-16. Owner: @gent L0rd - Project-2571.

## What changed

The content studio (open-higgsfield surface) stops looking like a generic AI tool and becomes the Mech Hangar — the same visual world as StudMechs: Terminal War, the cockpit, and the arrival station. One design language: dark industrial, mech-bay lighting, hanger gantries, client mechs racked in bays.

## Skin over open-higgsfield

The repo is already Next.js 16 + React 19 like our cockpit, with a single scoped CSS design system (`openhiggsfield.css`, near-black + lime accent). The skin keeps that engineering discipline and changes the visual identity:

- Ground: same near-black studio base.
- Accent: hangar amber (`#ffb000`) replacing lime, with alert-red reserved for compliance locks.
- Structure: hairline borders stay; new "gantry" verticals and bay slot frames around the model picker.
- The composer becomes the MECH CONSOLE: one prompt bar, one big DEPLOY button.
- The gallery becomes THE BAY RACK: each generation docks into a bay slot, numbered, with status striping (charging / live / failed).
- The model picker becomes the MECH SELECT: each model card reads like a mech class card (chassis name, class, loadout chips).
- The key modal becomes the AUTH GATE, styled like the station door, no lime anywhere on the locked state.
- Topbar becomes the HANGAR STRIP: hangar name, client mech in residence, bay count, deploy lamp.

## Landing page (new route)

One new page before the studio: `/hangar`.

Above the fold:

```text
STUDEX MECH HANGAR
"Your business, as a mech."

[ rack of client mechs, each a bay slot ]
  BAY 01  AFRICABIZ      cleared  LIVE
  BAY 02  MINIMEAT       pending  LOCKED
  BAY 03  CAFE-NOIR      pending  LOCKED
  ...
[ DEPLOY A NEW MECH ]   ← the upload-a-client button
```

- Each mech bay is a huge square tile (like a physical bay), amber outline when live, dull steel when locked, red compliance band across locked bays.
- Clicking a live bay enters that mech's studio session (settings preloaded: aspect ratios, default model, brand prompt suffix).
- DEPLOY A NEW MECH opens the client-upload flow: drag the client folder, the brief extracts, the mech racks.

## Why the client cares

The client lands, sees their own mech racked and lit, presses DEPLOY, and watches briefs become images and videos in a bay. It feels like commissioning a machine, not "using a tool." Same product, completely different feel.

## Build map

| Piece | Source | Change |
| --- | --- | --- |
| `/hangar` landing | new page | rack + deploy button, uses existing route shell |
| Studio skin | `openhiggsfield.css` | identity swap in one scoped file |
| Mech bay tile component | new | used by landing + studio header |
| Model catalog → mech cards | existing catalog data | class/loadout labels in the picker |
| Compliance band | metadata flag per mech | LOCKED bays render from the same flag the Mechs DB uses |

## Guardrails

- No new dependencies: the skin is CSS + one component file. The repo stays deployable everywhere.
- The lime accent file stays untouched as `openhiggsfield.css.original` for a one-command revert.
- Locked bays never expose a DEPLOY action; they show the compliance hold and the date it was filed. Same flag, same gates as the Mech Hangar registry.

## Creative direction — the reference stack

The hangar's mood pulls from three pillars, balanced in that order:

1. **Metal Gear Solid** — the military-industrial soul: briefing screens, codenames, hull numbers stencilled on bays, the codec-call energy in Hermes's greeting. Menus that feel like field equipment. Rung ladders, catwalk rails, caution striping.
2. **Blade Runner 2049** — the light: volumetric haze, one warm industrial key light against cold blue fill, giant negative space, dust motes in the beams. Typography is thin, wide, letterspaced. Silence between UI actions.
3. **Cyberpunk 2077** — the edge and tech texture: glitch accents on live states, holographic UI chips, neon signage for client names in the rack, dense micro-detail (rivets, cables, vents).

The rule that keeps it StudEx and not cosplay: **industrial realism first, decoration second.** Every glyph means something (bay numbers, hull codes, status lamps). The amber is sodium-vapor hangar light, not neon candy. When in doubt, MGS restraint wins over CP2077 excess; Blade Runner's light does the emotional work.

## The arrival video — "Descent to the Hangar"

Before the menu, one cinematic: the client's POV drops from deep space into the hangar. This is the piece Chief asked for: "a video coming into the mech hangar from deep space."

Shot concept (45–60s, 21:9 or 16:9 fallback, no dialogue, sound design only):

```text
0-08s  BLACK + radio crackle. A single amber runway light resolves.
08-18s POV falls through cloud deck; hull vibrations; blue atmosphere.
18-30s Clouds break. The station hangs in orbit: StudEx hangar, amber windows.
30-45s Entry run up the access lane between gantry towers, caution stripes
       strobing past, mech silhhouettes racked in the bays below.
45-55s Descend into bay one. The light catches a mech's shoulder plate.
       Cut to black. STUDEX MECH HANGAR — title burn-in.
```

Voice: none in the video itself. The first spoken line (Hermes, warm but military) comes AFTER the title, as the hangar interface fades in: "Welcome aboard. Your mech is in bay one."

### Production paths (pick by budget and tooling)

| Path | Tooling | Cost | Quality ceiling |
| --- | --- | --- | --- |
| A — Generate | Kling 2.5/3 Pro or Seedance 2.5 through the studio once a platform key lands; 6-8 shots stitched in ffmpeg | per-shot API cost | very high, fastest iteration |
| B — Build in-engine | three.js scene: camera rig falling through clouds into the bay (we own the game cockpit code) | $0 runtime | very good, becomes the real-time entry for the web app |
| C — Hybrid | generate the space/orbit establishing shots (A), engine for the bay interior (B), stitch | mixed | best of both; matches "real hangar" continuity |

Recommendation: **C.** Orbit + atmosphere reads better generated; the bay interior must match the actual app, so engine is right there. Both outputs can be assembled today without any new dependency.

### Where it lives

- Web: `/hangar` plays the 8-second compressed cut (bay descent + title) as the loader before the rack fades in. Full 55s cut is the client welcome for first login.
- The five existing content-studio daily tracks keep their lane; this video is a landing cinematic, not a daily post.

## Cleared-client update (2026-12-16)

Chief confirmed the Russian partner lanes are cleared by human sign-off. The bay rack reflects this: those mechs render LIVE (amber), unlocked for generation work in their own lanes. Bay state now mirrors the human-verified compliance flags recorded per client — no documents, only status.

## Repo + cross-machine plan (2026-12-16)

Chief's instruction: push the studio to a repo, then continue the build from another machine while he brings his game agent in.

Local state to push:

- `/tmp/doop` — Doop studio clone (Bun-locked upstream, npm-installed locally; server + web verified booting: doop server :4400, vite :4300, MCP :4400/mcp, websocket :4400/ws). `.env` holds metadata-only key flags, no values.
- `/tmp/open-higgsfield` — content-generation studio clone (Next.js 16, catalog-driven render lanes).
- `/tmp/agentcraft` — Minecraft hangar sim reference (MIT; Java 25 + Node 22).
- StudEx-side specs: `docs/design-studio-mech-hangar.md`, `docs/agentcraft-hangar-brief.md`, `docs/studex-customer-platform.md`.

Target repo plan: one GitHub repo (`studex-design-studio` or `studex/mech-hangar`) holding Doop + open-higgsfield as submodules or vendored snapshots, the StudEx docs, the `/hangar` skin work, and a `.env.example` with key NAMES only. Licensing discipline: Doop is AGPL-3.0 (stays AGPL when forked); open-higgsfield and agentcraft are MIT.

Takeover on another machine: clone the repo, run both dev stacks with the same env keys from the vault, continue skin + key wiring there. The Mac seat hands off with this state documented.
