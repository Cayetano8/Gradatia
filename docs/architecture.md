# System Architecture

## Application surfaces

1. **Patient Web Portal**
   - Login (patient-only)
   - AI chat interface
   - Session history and consent notices
   - Language toggle (EN/ES)

2. **Psychologist Web Portal**
   - Login (clinician-only)
   - Patient list
   - Summary and alert timeline
   - Document upload and review
   - AI assistant for interaction insights

3. **Backend/API Layer**
   - Auth and RBAC
   - Conversation/message APIs
   - Summary generation jobs
   - Red-flag policy engine
   - Alert notification service
   - Audit and usage metering

4. **AI Layer**
   - Conversation model
   - Summarization model
   - Risk/red-flag classifier
   - Retrieval (patient-scoped only)
   - Prompt policy enforcement (no diagnostics)

5. **Data Layer**
   - PostgreSQL (core records)
   - Object storage (documents)
   - Vector index (patient-scoped embeddings)
   - Immutable audit log store

## Tenant isolation rules

- Every patient record belongs to one psychologist.
- Every conversation/message/document includes `patient_id` and `psychologist_id`.
- Retrieval queries must always include patient boundary filters.
- Psychologist AI queries can only target assigned patients.

## Event workflow summary

1. Patient sends message.
2. AI response generation + risk classification run in parallel.
3. Message + metadata persisted.
4. If risk threshold exceeded, red-flag alert sent immediately.
5. Session summaries generated on schedule or on session-close.
6. Psychologist dashboard refreshes with new summaries/alerts.
