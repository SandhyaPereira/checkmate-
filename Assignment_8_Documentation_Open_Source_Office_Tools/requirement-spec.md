# Job Recruitment Portal - Requirement Specification

## Document Control
Version: 1.1  
Owner: Business Analysis Team  
Status: Review Draft

## 1. Purpose
The Job Recruitment Portal (JRP) enables candidates to discover and apply for jobs, employers to manage openings, referrers to submit referrals, and administrators to govern access and audit activity.

## 2. Business Objectives
- Reduce manual recruiting administration.
- Give candidates transparent application status.
- Provide employers a consistent job-posting and applicant-review workflow.
- Support controlled referrals and administrative auditability.

## 3. Stakeholders
Candidate, Employer, Referrer, Super Admin, Recruitment Operations, Information Security, and Support.

## 4. Functional Requirements
### 4.1 Registration
- **FR-01:** The system shall allow a Candidate, Employer, or Referrer to register with name, email, password, and role.
- **FR-02:** The system shall reject registration when a mandatory field is blank.
- **FR-03:** The system shall prevent a duplicate active account using the same email address.

### 4.2 Job Management
- **FR-04:** An authenticated Employer shall be able to create a job draft.
- **FR-05:** The owning Employer shall be able to publish a valid draft as an Open job.
- **FR-06:** The owning Employer shall be able to close an Open job.

### 4.3 Search and Apply
- **FR-07:** Candidates shall be able to search Open jobs by keyword and filter by location, employment type, and skill.
- **FR-08:** An authenticated Candidate shall be able to submit one application to an Open job with a valid resume.
- **FR-09:** The system shall prevent duplicate active applications by the same Candidate to the same job.
- **FR-10:** Candidates shall be able to view current application status.

### 4.4 Referrals and Administration
- **FR-11:** An authenticated Referrer shall be able to submit a candidate referral for an Open job.
- **FR-12:** A Super Admin shall be able to suspend an Active user after entering a reason.
- **FR-13:** Administrative account-status changes shall be audit logged.

## 5. Non-Functional Requirements
- **NFR-01:** 95% of job-search requests under a test load of 100 concurrent users shall return the first page within 2 seconds.
- **NFR-02:** Browser-to-server traffic shall use HTTPS with TLS 1.2 or later.
- **NFR-03:** Production availability shall be at least 99.5% monthly, excluding approved maintenance.

## 6. Assumptions and Dependencies
The solution depends on email delivery, secure resume storage, employer master data, and production identity/security services.

## 7. Verification
Requirements will be verified through functional tests, negative tests, performance tests, security configuration review, and traceability to user stories/test cases.
