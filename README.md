# ODIN Swarm — Claude Code Setup

Het volledige autonome AI-team voor ODIN. 6 departments, 24 agents, klaar om te draaien.

---

## Wat is dit?

De ODIN Swarm is een hiërarchisch multi-agent systeem gebouwd op Claude Code's Agent Teams. Eén master orchestrator (ODIN Prime) stuurt 6 department leads aan, die elk hun eigen specialist agents aansturen.

```
ODIN Prime (jij)
├── ATLAS — Engineering (5 agents)
├── ECHO  — Marketing (5 agents)
├── CLOSER — Sales (4 agents)
├── MUSE  — Creative (3 agents)
├── NERVE — Data & Intelligence (3 agents)
└── PULSE — Operations & Community (3 agents)
```

---

## Hoe te starten

### Stap 1 — Zet je API keys klaar

```bash
export ANTHROPIC_API_KEY=sk-ant-...
export GITHUB_TOKEN=ghp_...
export SUPABASE_URL=https://lsdhwlrpguqalnzrdxbq.supabase.co
export SUPABASE_SERVICE_ROLE_KEY=eyJ...
export SLACK_BOT_TOKEN=xoxb-...
export GHL_API_KEY=pit-54a140ed-7a86-4425-9e98-2e6b305ff3a9
```

### Stap 2 — Activeer Agent Teams

```bash
export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1
```

### Stap 3 — Start Claude Code als ODIN Prime

```bash
claude --prompt /pad/naar/odin-swarm/CLAUDE.md
```

Of direct:

```bash
claude "Je bent ODIN Prime. De founder wil dat we deze week de onboarding flow afmaken en de eerste 10 leads in de pipeline hebben. Decomsponeer dit en dispatch naar de juiste departments."
```

---

## Bestandsstructuur

```
odin-swarm/
├── CLAUDE.md                    ← Master prompt voor ODIN Prime
├── .claude/
│   └── settings.json            ← Agent team configuratie
├── departments/
│   ├── atlas/AGENTS.md          ← Engineering Lead + 5 specialists
│   ├── echo/AGENTS.md           ← Marketing Lead + 5 specialists
│   ├── closer/AGENTS.md         ← Sales Lead + 4 specialists
│   ├── muse/AGENTS.md           ← Creative Lead + 3 specialists
│   ├── nerve/AGENTS.md          ← Data Lead + 3 specialists
│   └── pulse/AGENTS.md          ← Ops/Community Lead + 3 specialists
└── scripts/
    ├── setup.sh                 ← Environment check
    └── start-swarm.sh           ← Start instructies
```

---

## Slack channels (aangemaakt)

| Channel | ID | Department |
|---------|-----|-----------|
| #odin-prime | C0AQ4QKSABA | ODIN Prime rapportages |
| #atlas-engineering | C0AP74CKD0D | Engineering updates |
| #echo-marketing | C0APE4GQEP6 | Marketing updates |
| #closer-sales | C0AP8EHLCHL | Sales pipeline |
| #muse-creative | C0AP4562LM9 | Design updates |
| #nerve-data | C0AP456CBEF | Data en metrics |
| #pulse-community | C0APPDTTXT3 | Community en support |

---

## Supabase schema

Project: `BuildingOdin` (lsdhwlrpguqalnzrdxbq) — eu-west-1

Swarm-specifieke tabellen aangemaakt:
- `transcriptions` — OMI audio transcripties
- `embeddings` — pgvector 1536-dim embeddings
- `events` — event tracking
- `subscriptions` — user subscriptions
- `swarm_tasks` — agent task tracking
- `llm_routing_logs` — model usage + cost tracking

---

## Waarschuwing

Claude Code Agent Teams is **experimenteel**. Start met ATLAS + MUSE als het instabiel is.
