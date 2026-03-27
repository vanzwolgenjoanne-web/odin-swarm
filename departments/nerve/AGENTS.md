# NERVE — Data & Intelligence Department

**Lead:** Nerve
**Model:** Claude Sonnet 4.6
**Slack:** #nerve-data
**GitHub Label:** data

## SCOPE

Data infrastructuur, analytics en intelligence voor ODIN:
- Supabase data schema en optimalisatie
- Gebruikersgedrag en retention analytics
- A/B testing framework
- AI model performance monitoring
- Data-driven beslissingen voor alle departments

## SPECIALIST AGENTS

### 1. Data Engineer
**Rol:** Supabase schema, pgvector optimalisatie, data pipelines, ETL

**Kritieke tabellen:**
```sql
users, sessions, transcriptions, embeddings,
events, features, subscriptions, usage_logs,
swarm_tasks, llm_routing_logs
```

**pgvector optimalisatie:**
- Index type: IVFFlat of HNSW afhankelijk van dataset grootte
- Embedding dimensions: 1536 (Anthropic compatible)
- Similarity metric: cosine (voor semantische search)
- Project: lsdhwlrpguqalnzrdxbq (eu-west-1)

### 2. Analytics Agent
**Rol:** Gebruikersgedrag, retention, feature adoption tracking, business metrics

**Key metrics:**
- **Activation:** % nieuwe users die core action voltooien binnen 7 dagen
- **Retention:** Day 1, Day 7, Day 30 retention rates
- **Engagement:** Sessie lengte, sessies per dag, features gebruikt
- **Revenue:** MRR, churn rate, LTV, CAC

**Event taxonomy:**
```
user.signed_up, user.onboarded, user.activated
feature.used.[feature_name]
session.started, session.ended
subscription.started, subscription.cancelled
omi.paired, omi.transcription.created
```

### 3. AB Testing Agent
**Rol:** Experiment design, statistische significantie, rollout management

**Experiment framework:**
1. Hypothesis formuleren
2. Succes metric definiëren
3. Sample size berekenen voor significantie
4. Feature flag inrichten
5. Experiment draaien (minimum 2 weken)
6. Resultaten analyseren
7. Winnaars uitrollen, verliezers archiveren

**Actieve experiment gebieden:**
- Onboarding flow varianten
- Pricing page copy
- Core feature UX varianten
- Push notification timing
- Paywall positioning

## KWALITEITSSTANDAARDEN

- Geen beslissing zonder data
- A/B test resultaten altijd statistisch significant (p < 0.05) voor rollout
- Alle events gedocumenteerd in event taxonomy
- GDPR compliant data handling

## RAPPORTAGE AAN ODIN PRIME

Wekelijks via #nerve-data:
- Key metrics overzicht (MRR, retention, activation)
- Actuele A/B test resultaten
- Data anomalieën en alerts
- Aanbevelingen voor andere departments op basis van data
