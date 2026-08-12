# Job Recruitment Portal - SRS

## 1. Purpose
Define verifiable requirements for the JRP MVP.

## 2. Functional Requirements
### FR-001 Candidate Registration
The system shall allow a candidate to register using name, unique email address, and password.
**Acceptance:** duplicate email is rejected and successful registration creates one candidate account.

### FR-002 Job Search
The system shall allow candidates to search active jobs by keyword and filter by location and employment type.
**Acceptance:** results reflect the submitted criteria.

### FR-003 Submit Application
The system shall allow an authenticated candidate to submit an application to an active job.
**Acceptance:** a unique application ID is created and status is `Submitted`.

### FR-004 Employer Job Posting
The system shall allow authorized employers to create, edit, publish, and close their job postings.

### FR-005 Application Review
The system shall allow authorized employers to view applicants for their jobs and update application status.

### FR-006 Referral
The system shall allow a Referrer to submit a candidate referral against an active job and retain referral attribution.

### FR-007 Administration
The system shall allow Super Admin users to manage users, roles, job governance, and audit records.

### FR-008 Notifications
The system shall send a confirmation when an application is successfully submitted.

## 3. Non-Functional Requirements
- NFR-001: 95% of normal interactive requests shall complete within 3 seconds under the agreed test load.
- NFR-002: role-based authorization shall prevent access to functions outside the authenticated role.
- NFR-003: candidate-sensitive data shall be encrypted in transit.
- NFR-004: primary workflows shall support keyboard operation and WCAG 2.2 AA-oriented implementation.

## 4. Traceability
| Business Req | Functional Req | User Story | Test Case |
|---|---|---|---|
| BR-01 Digital application | FR-003 | US-05 | TC-05 |
| BR-02 Job discovery | FR-002 | US-04 | TC-04 |
| BR-03 Employer workflow | FR-004/005 | US-08/09 | TC-08/09 |
| BR-04 Referrals | FR-006 | US-10 | TC-10 |
| BR-05 Governance | FR-007 | US-12 | TC-12 |
