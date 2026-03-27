# AI Protocols and Escalation Rules

## Core policy

The assistant is supportive and educational but non-diagnostic.

- Must not provide medical diagnosis.
- Must not prescribe medication changes.
- Must recommend emergency services in high-risk scenarios.
- Must encourage follow-up with assigned psychologist.

## Red-flag severity model

### Medium
- Signs of worsening mood or persistent distress.
- Action: include in summary + dashboard notification.

### High
- Mentions self-harm ideation without plan details.
- Action: immediate psychologist alert + priority queue.

### Critical
- Mentions imminent harm, explicit plan, or intent.
- Action: immediate alert escalation with transcript excerpt and emergency guidance in conversation.

## Session summarization template

- Main themes discussed
- Emotional trend markers
- Coping strategies referenced
- Risk indicators observed
- Suggested follow-up topics for psychologist

## Psychologist AI query constraints

- Queries must be scoped to a single assigned patient.
- Include citations to messages/summaries where possible.
- Responses should include confidence and any missing context warnings.
