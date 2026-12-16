# StudEx Design Studio — cross-machine handoff

State as of 2026-12-16. Owner repo: TumeloRamaphosa/RS1-POC (this folder).

## What runs where

| Piece | Upstream | Local clone | Ports | Status |
| --- | --- | --- | --- | --- |
| Doop (multiplayer design canvas + agent MCP) | github.com/doop-design/doop (AGPL-3.0) | /tmp/doop on Mac mini | web :4300, server :4400, mcp :4400/mcp, ws :4400/ws | boots clean (npm install ok, bun-locked upstream) |
| OpenHiggsfield (content generation studio) | github.com/wide-trace/open-higgsfield (MIT) | /tmp/open-higgsfield on Mac mini | dev :3000 | cloned, catalog-driven; pnpm project |
| AgentCraft (Minecraft hangar sim ref) | github.com/blendi-remade/agentcraft (MIT) | /tmp/agentcraft on Mac mini | game | reference only; needs Java 25 |
| Higgsfield CLI | npm @higgsfield/cli v1.2.2 | installed global ($HOME/.local/bin/higgsfield) | — | auth COMPLETED (token in $HOME/.config/higgsfield/credentials.json), workspace ca7da448... |
| Higgsfield skills pack | npx skills add higgsfield-ai/skills | Documents/Codex/.agents/skills/higgsfield-* | — | 9 skills installed (generate, soul-id, video, brandkit etc.) |

## Key lanes (names only — values live in vaults, never repo)

- OPENROUTER_API_KEY — present in Mac env (covers GLM-5.3, Kimi K3, DeepSeek, Qwen roster in Doop)
- ANTHROPIC_API_KEY, OPENAI_API_KEY, GEMINI_API_KEY (oauth_creds.json + AI Studio key), XAI_API_KEY — present on Mac
- Higgsfield — authenticated via browser (higgsfield auth login DONE)
- Ollama — local, NO key; wire as Doop custom provider base-url http://127.0.0.1:11434/v1 + DOOP_CUSTOM_PROVIDER_PRIVATE_HOSTS=true
- MISTRAL_API_KEY / FREPIK_API_KEY / GLM direct — pending drop in /tmp/studio-key-drop/keys.env (still EMPTY — Chief to paste + say loaded)

## Next machine takeover (clone this repo, then)

1. git clone --recurse-submodules the three upstreams OR clone them fresh (urls above).
2. cp .env.example .env for Doop; add metadata flags; then wire real values from the machine's vault — never from this repo.
3. Doop: npm install (bun-locked; pnpm refuses), npm run dev → :4300 web, :4400 server+MCP.
4. open-higgsfield: pnpm install && pnpm dev → :3000.
5. Verify: open both, connect an MCP agent (claude/codex/mistral vibe), run one frame design + one model generate.
6. Continue the /hangar skin build per design-studio-mech-hangar.md in this folder.
