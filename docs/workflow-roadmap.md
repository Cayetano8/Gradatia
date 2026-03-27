# Product Workflow Roadmap

## Vision

Create a secure AI-assisted platform where:
- Patients can interact with a non-diagnostic therapeutic AI.
- Psychologists can monitor trends, receive summaries, and get immediate red-flag notifications.
- Data is isolated per patient and accessible only to authorized clinicians.

## Phase 1 (Weeks 1-2): Foundation

- Role-based auth with separate login portals.
- Core entities and relational schema.
- Bilingual UX architecture (English/Spanish).
- Basic chat flow persistence and transcript storage.

## Phase 2 (Weeks 3-4): Clinical Operations MVP

- Session summarization pipeline.
- Psychologist dashboard with patient roster and timeline summaries.
- Rule-driven red-flag detection + alerts.
- Basic audit logging and throttling controls.

## Phase 3 (Weeks 5-6): Safety and Context

- Patient-scoped document ingestion.
- Retrieval layer with per-patient context boundaries.
- Psychologist-AI "interaction analysis" assistant.
- Escalation protocol policy engine.

## Phase 4 (Weeks 7-8): Hardening + Pilot

- Advanced security controls (MFA, stricter key rotation, immutable logs).
- Incident response runbook and recovery testing.
- Beta pilot onboarding process and KPI tracking.

## Future roadmap

- Live multi-party chat (patient + psychologist + AI).
- Mobile applications (iOS/Android) using the same API.
- Outcome analytics and protocol optimization tooling.
