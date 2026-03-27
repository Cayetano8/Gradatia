# Gradatia

Gradatia is a HIPAA-oriented, bilingual (English/Spanish) AI-assisted mental health platform with separate patient and psychologist experiences.

## Repository structure

- `apps/patient-web`: patient-facing web application.
- `apps/clinician-web`: psychologist-facing web application.
- `apps/api`: backend/API and background workflows.
- `packages/ui`: shared design system and bilingual UI primitives.
- `packages/ai-core`: AI policies, prompt templates, and orchestration.
- `packages/security-policies`: security controls, checklists, and policy-as-code stubs.
- `docs`: architecture, data model, API contracts, roadmap, and compliance notes.
- `presentation`: investor/partner presentation artifacts.

## Immediate implementation workflow

1. Build authentication and strict role separation (patient vs psychologist).
2. Implement tenant-safe data access with row-level security.
3. Launch patient chat + psychologist dashboard summary feed.
4. Add red-flag detection and immediate alerting workflow.
5. Add patient-document context injection with strict data isolation.
6. Add quotas/rate limiting and audit logs for abuse prevention.
7. Prepare for mobile clients by keeping all core logic in API services.

## Important legal/compliance note

This repository provides a technical foundation and planning materials. Production HIPAA compliance requires contractual, operational, and legal controls (including BAAs with all relevant vendors), beyond source code alone.
