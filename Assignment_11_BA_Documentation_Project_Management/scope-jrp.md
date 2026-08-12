# Job Recruitment Portal - Scope Document

## Purpose
Create a secure portal that connects Candidates, Employers, Referrers, and Super Admin users through a consistent recruitment workflow.

## Business Objectives
- Reduce manual application handling and email follow-up.
- Allow employers to publish and manage vacancies.
- Allow candidates to search, apply, and track application status.
- Support employee/referrer referrals with traceability.
- Provide administration, auditability, and basic reporting.

## Stakeholders
| Stakeholder | Responsibility |
|---|---|
| Candidate | Register, maintain profile, search and apply |
| Employer | Post jobs, review applications, update status |
| Referrer | Submit and track referrals |
| Super Admin | User/job governance, configuration, audit |
| Product Owner | Priorities and acceptance |
| BA | Requirements, traceability, change control |

## In Scope
Registration/authentication; candidate profile; job posting; search/filter; applications; referrals; application status; admin; notifications; audit log; basic reports.

## Out of Scope
Payroll, onboarding, background checks, external social-network scraping, AI hiring decisions, and full HRIS replacement.

## Constraints
Responsive web application; role-based access; WCAG-oriented UI; protected candidate data; limited MVP delivery window.

## Assumptions & Dependencies
Email service is available; employers provide accurate job data; privacy/legal review occurs before production; hosting and identity services are available.

## Success Criteria
Core candidate-to-application flow passes acceptance testing; no critical security defects; requirements trace to tests; stakeholders approve MVP scope.
