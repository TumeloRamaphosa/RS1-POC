# StudEx Customer Platform — One Cockpit, Two Modes

Date: 2026-12-16. Owner: @gent L0rd - Project-2571.

## The product idea

Clients get ONE cockpit. Two modes share the same visual language, the same agent roster, and the same talking agent:

- **GAME mode** — StudMechs: Terminal War. The client plays: briefings from Agenta, DEFEND/RAID/ESCORT/CLEANSE missions, upgrades, market-defense meta.
- **OPS mode** — the client's business cockpit. The same Agenta persona, now talking them through their real Mech OS: goals, tasks, agent dispatches, approvals, audit, and their lane work (coffee, meat, rides, whatever their mech does).

While the client plays, the OS keeps operating their business in the background. When they leave the game and open OPS mode, Agenta briefs them like a mission: what happened, what needs a decision, what is waiting on their one-tap approval.

```text
              ┌────────────────────────────┐
              │      ONE COCKPIT UI        │
              │  (same 3D seat + Agenta)   │
              └───────┬────────────┬───────┘
                GAME MODE       OPS MODE
             StudMechs play   business ops
             (three.js)       (Mech OS tasks)
                      \          /
                   AGENT OS SERVER
        (agent calls · routing · blackboard · audit)
                       |
              MECH OS per client
   (own VM · git · Drive · voice lane · approvals)
```

## The arrival layer (before either mode)

Before a client reaches GAME or OPS, they pass through ONE front door — the Space Station. Hermes is the talking greeter at arrival, powered by the real Hermes gateway:

```text
client arrives (web link / mobile app)
      |
  ┌──────────────────────────┐
  │  SPACE STATION — ARRIVAL │   Hermes greets by voice
  │  talking Hermes at intake│   checks who they are
  └────────────┬─────────────┘   routes them onward
               |
     ┌─────────┴──────────┐
     v                    v
  GAME mode            OPS mode
  (StudMechs play)   (business cockpit)
```

What Hermes does at the door:

1. Greets the visitor by voice ("Welcome aboard Station StudEx").
2. Identifies them: returning Mech client (login/passkey), new visitor, or Chief.
3. Routes: clients into their Mech's OPS seat (or GAME mode if they came to play), visitors into a demo tour, Chief straight into command.
4. Records the arrival as an auditable OS event: who, when, how they were routed.

This is why the arrival layer must use the REAL Hermes gateway (MacBook/Mac mini lane on 8642), not a scripted chatbot: the same gateway that runs daily 9AM agent checks is the doorman, so arrival is an agent event in the OS's own audit trail.

## Why this works as a customer platform

- The game is the onboarding and the retention hook. The OS is the product that actually runs their business. One purchase, one seat, one persona.
- The talking agent (Agenta) is coherent in both modes because she IS the coordinator in both. In-game she briefs missions; in ops she briefs the day.
- The Mech Hangar (`Pending KYC → Ready to deploy → Live`) is the deployment spine behind this: a client is one Mech row, one cockpit seat, one VM.
- Voice already exists: Twilio voice bridge on the VPS (tested live to Chief's number), faster-whisper transcription, Kimi brain lane. OPS mode's talking agent rides the same voice stack; web cockpit uses mic capture -> transcription -> agent reply -> speech out.

## What exists vs what needs building

| Layer | State | Where |
| --- | --- | --- |
| Game cockpit (three.js, procedural mech, briefing loop) | built v0.1 | `2026-12-10/game-studio-plugin-game-studio-openai-2/` |
| Agent OS server (chat, orchestrate, broadcast, blackboard) | built + smoke-tested | `GitHub/Linux-Studex-/server/` |
| Voice bridge (Twilio + transcription) | live, tested call placed | VPS `:3101` |
| Mech Hangar deployment register | documented, Notion-side | Mech Hangar page |
| **Cockpit shell that switches GAME / OPS mode** | not built | new, cockpit app |
| **Talking-agent web loop (mic -> agent -> speech)** | not wired to web | new, cockpit app |
| **Per-mech customer auth** | not built | one login per Mech row |
| **OPS task cards fed by the real Mech OS** | not built | route OS server events into cockpit cards |

## Build order

1. **Cockpit shell** — one web app: 3D seat, top-right GAME/OPS toggle. Reuse the game's rendering style; OPS mode keeps the seat and swaps HUD for task cards.
2. **Agenta voice loop** — mic in -> whisper -> agent brain (Kimi/mistral through Model Bridge) -> speech out. In GAME mode she reads mission briefings; in OPS mode she reads the day brief.
3. **OPS HUD** — cards pulled from the Agent OS server: my tasks, approvals waiting, agent reports, money lane status.
4. **Per-mech seat** — sign-in bound to a Hangar mech row; cockpit talks to THAT mech's VM lanes only.
5. **Live pilot** — one live mech (Biltong Gold or Uvelka) runs OPS mode for a real week; the game stays the retention layer.

## Guardrails

- Approvals: OPS-mode one-tap is the same typed-yes gate — spend, external sends, and client deliveries still need the human tap.
- Game data (scores, missions) and business data (orders, money) live in separate tables. Losing a mission affects the game meta, never the business ledger.
- The persona is the bridge, not the data: Agenta reads from both stores, but game state never writes to business state.
- Voice loop rate-limits per seat; no voice spend without the mech's policy cap.

## Client onboarding compliance note (2026-12-16)

The operator has confirmed AfricaBiz has cleared compliance with human (attorney) sign-off. The studio may therefore onboard AfricaBiz as its first live client — but the operator has also confirmed that the private compliance artifacts (KYC documents, attorney records) will NOT be shared into the studio workspace or any agent repo. Those records stay in their existing private store.

Studio onboarding must therefore treat compliance artifacts as follows:

- The studio consumes ONLY business-side inputs: business note, strategy documents, product links, brand assets.
- The compliance status itself is recorded as a metadata flag ("cleared — human-verified, date, artifact location NOT in repo"), never as the documents themselves.
- Other clients onboard the same way: each one needs its own human-verified compliance flag before generation lanes open. AfricaBiz is first; the rest of the DStudex client lanes (Minimeat, Cafe-Noir, Factory, Dronie, Russia-Global, Uvelka, Amigo, Timbucktoo, Stud-Bot-A-Team) follow the same pattern, each gated by its own verified flag.

