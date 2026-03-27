# TODOS

## P1 — Before Coding

### Re-spec data model for Drift/SQLite
- **What:** Translate data model from Isar-style (NoSQL) to Drift schema (SQL tables, enums, indexes)
- **Why:** CEO review switched from Isar to Drift. Map<String,bool> needs JSON column or separate table. Emotion and trigger_tag need enum definitions. Indexes needed on timestamp columns.
- **Effort:** S (CC: ~15 min)
- **Depends on:** Nothing
- **Source:** CEO review cross-model tension #1

## P2 — Parallel with User Interviews

### Competitive deep dive on Lock In (lockin.trade)
- **What:** Try Lock In app, screenshot UX flow, identify feature gaps, check r/daytrading reviews
- **Why:** Differentiation needs to be more specific than "analytics vs therapy." Need to know exactly what Lock In does and doesn't do.
- **Effort:** S (human: 2h, manual research)
- **Depends on:** Nothing
- **Source:** CEO review

## Deferred from Phase 1

### Homescreen widget for 1-tap FOMO Reset
- **What:** iOS WidgetKit + Android App Widgets for direct FOMO Reset access from homescreen
- **Why:** Captures the exact moment of weakness (1-tap access). Deferred because L effort (2 native implementations) and core loop not yet validated.
- **Effort:** L (CC: ~1h, but native platform code on both iOS and Android)
- **Depends on:** Phase 1 validation — users actually use FOMO Reset feature
- **Source:** CEO review expansion #4, deferred after outside voice
