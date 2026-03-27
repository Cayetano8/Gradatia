# Security & HIPAA-Oriented Checklist

## Identity and access

- [ ] Separate authentication flows for patients and psychologists.
- [ ] Enforce RBAC and least privilege access.
- [ ] Enable MFA for psychologists and administrators.
- [ ] Session expiration and refresh token rotation.

## Data protection

- [ ] Encrypt data in transit (TLS 1.2+).
- [ ] Encrypt data at rest for DB, storage, and backups.
- [ ] Strict tenant isolation at query and row-level policy layers.
- [ ] PHI minimization in logs and telemetry.

## Application security

- [ ] Rate limiting by IP, user, and endpoint.
- [ ] Token usage quotas and abuse controls.
- [ ] Content scanning for malicious uploads.
- [ ] Secure file access via short-lived signed URLs.

## AI safety controls

- [ ] Non-diagnostic response policy enforcement.
- [ ] Red-flag policy engine with severity levels.
- [ ] Human escalation path for crisis scenarios.
- [ ] Prompt and retrieval guardrails against cross-patient leakage.

## Monitoring and operations

- [ ] Centralized logging and anomaly detection.
- [ ] Immutable audit trail for PHI access events.
- [ ] Backup/restore testing and disaster recovery drills.
- [ ] Incident response runbook with owner assignments.

## Compliance operations

- [ ] Business Associate Agreements (BAAs) with all relevant vendors.
- [ ] Risk assessment and documented safeguards.
- [ ] Workforce access/training policy.
- [ ] Breach notification workflow.

> This checklist supports implementation planning and is not legal advice.
