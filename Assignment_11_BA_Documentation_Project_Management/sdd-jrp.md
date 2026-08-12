# Job Recruitment Portal - Software Design Document

## Architecture
A layered web design separates responsive UI, application/API services, authentication/authorization, relational persistence, and notification integration.

## Components
| Component | Responsibility |
|---|---|
| Web UI | Candidate, Employer, Referrer, Admin screens |
| Auth Service | Authentication, session/token handling, RBAC |
| Job Service | Job lifecycle and search |
| Application Service | Submission, status, candidate/application rules |
| Referral Service | Referral creation and attribution |
| Notification Service | Application/status messages |
| Admin/Audit | Governance and audit events |
| Relational DB | Users, profiles, jobs, applications, referrals, audit |

## Key Data Relationships
Employer 1:M Job; Candidate 1:M Application; Job 1:M Application; Referrer 1:M Referral; Job 1:M Referral.

## Security
Least-privilege RBAC, secure password storage through an identity provider or approved hashing mechanism, TLS, audit logging, input validation, and protected administrative functions.

## Error Handling
Validation errors are specific and recoverable; duplicate submission is prevented; unexpected errors use a correlation ID without exposing sensitive internals.

## Design Decisions
MVP favors a modular monolith/API boundary to reduce delivery complexity while preserving service separation for future scaling.
