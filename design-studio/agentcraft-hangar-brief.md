# AgentCraft → StudEx Mech Hangar adaptation brief

Date: 2026-12-16. Trigger: Chief dropped the Notion "Mech Hangar — Deployment" page link and the `blendi-remade/agentcraft` repo in one message.

## What AgentCraft is (verified from the repo, MIT)

A Minecraft (Fabric 26.3) studio where a Claude-agent team does real repo work: lead agent (Marlow) plans onto a Task Wall, workers (Juniper, Kit, Wren, Rowan, Tove) sit at pixel desks in their own git worktrees, monitors stream their logs, they walk over and ask the human when a decision is needed, and nothing merges without the human pressing Merge. Nothing pushes. Foreman (Node + TS) owns state; the mod is just the window.

Why Chief cares: this is a literal, playable version of the Mech Hangar concept — a persistent 3D facility where you SEE your agent fleet working, and where clients could visually feel their own mech/crew.

## Key facts that shape the StudEx adaptation

- Runs on macOS (Java 25, Node 22+, Minecraft Java + Fabric; `node tools/unix.mjs launch`).
- Backend options: `sim` (no API), Claude (`ANTHROPIC_API_KEY` or Claude Code login), Codex (CLI login), mixed engines per agent (`--engines kit=codex,wren=claude`).
- Safety model already matches our rules: worktrees always, merge-by-human-only, no network pushes, in-game permission prompts for risky commands, clear authorship.
- Foreman and game separate: game closed = agents keep working.
- Protocol documented in `docs/protocol.md`; HQ builds itself or via `/agentcraft hq`.
- Cost: small goals = a few dollars on Claude tokens; cheaper via sonnet/low effort or Codex.

## StudEx mapping — AgentCraft as the MECH HANGAR SIM

| AgentCraft | StudEx Mech Hangar |
| --- | --- |
| Studio HQ world | The hangar itself: bay rack + desks + Task Wall |
| Agent crew (6 pixel characters) | Mech crew droids, named per StudEx roster (Robusca-01 etc.) |
| Task Wall kanban | The Mech's ops board (goals/tasks) in 3D |
| Monitors streaming agent logs | Bay telemetry screens (the exact thing Chief wants clients to watch) |
| Podium decisions | Chief's approval gate, in-world |
| Merge station | Client deliverable accept (one-tap yes) |
| Foreman state | Same audit trail as the OS; game closeable, work continues |

## What it is NOT

- Not a replacement for the web cockpit or the content studio. It is the 3D visual layer for watching the fleet work (and the game-adjacent retention layer Chief described).
- Not a customer surface on day one: it uses Minecraft as runtime. First internal, then "client tour" seats.
- Not the Notion page itself: the Notion page remains the deployment register; this sim is the visual twin of its Live state.

## Integration plan (3 steps)

1. **Run the sim locally** (`--backend sim`) on the Mac: zero API cost, proves the studio, gives us the visual hangar. Requires Java 25 + Node 22 on this box.
2. **Name + skin pass**: agents renamed to StudEx roster (Robusca-01, Hermes-02...), amber sodium-light lighting pack to match our hangar identity, bay numbers per Mech registry.
3. **Wire real ops** (later, gated): point Foreman at one StudEx repo with Claude login; Task Wall mirrors the Mech's real build list. Merge-station = typed-yes gate preserved.

## Immediate decision needed

Java 25 + Minecraft Java are REQUIRED. If this Mac has neither (or licensing is a blocker), the sim runs on the VPS/GCP or a crew machine instead — tell me which seat and I adapt the launch plan.
