# Assignment 6 - Software Requirements Specification (SRS)
## Project: Job Recruitment Portal (JRP)

## 1. Purpose
This SRS defines measurable and verifiable functional requirements for the Job Recruitment Portal. The portal supports Candidates, Employers, Referrers, and Super Admin users.

## 1.1 Requirement Language
- **Shall** = mandatory requirement that must be implemented and verified.
- **Will** = statement of fact, intent, or expected system behavior that is not used as the primary requirement keyword.
- **Should** = recommendation or desirable capability that is not mandatory for baseline acceptance.

## 1.2 Business Requirements
- **BR-01:** Enable candidates to discover and apply for suitable job opportunities online.
- **BR-02:** Enable employers to create and manage job openings and receive applications.
- **BR-03:** Enable employee/referrer-based candidate referrals.
- **BR-04:** Provide controlled administration, security, and auditability.
- **BR-05:** Provide clear application and referral status visibility.

## 2. Functional Requirements

### 2.1 Registration and Authentication
#### 2.1.1 User Registration - FR-REG-01
The system shall allow a Candidate, Employer, or Referrer to create an account by providing name, email address, password, and user role.

**Verification:** Submit valid registration data for each supported role and confirm that exactly one account is created.

#### 2.1.2 Mandatory Field Validation - FR-REG-02
The system shall prevent account creation when any mandatory registration field is blank and shall display a field-level validation message.

**Verification:** Leave each mandatory field blank individually and verify that registration is blocked.

#### 2.1.3 Duplicate Email Prevention - FR-REG-03
The system shall prevent creation of a second active account using an email address already associated with an existing account.

**Verification:** Attempt registration using an existing email address and verify that no duplicate account is created.

#### 2.1.4 Password Reset - FR-REG-04
The system shall allow a registered user to request a password-reset link using the email address associated with the account.

**Verification:** Request a reset for a registered email and verify that a reset request is generated without exposing the existing password.

### 2.2 Job Posting
#### 2.2.1 Create Job Draft - FR-JOB-01
The system shall allow an authenticated Employer to create a job draft containing title, description, location, employment type, required skills, experience level, and closing date.

**Verification:** Save a job with all mandatory fields and verify status = Draft.

#### 2.2.2 Publish Job - FR-JOB-02
The system shall allow the owning Employer to publish a valid job draft, changing its status to Open and making it available in candidate search results.

**Verification:** Publish a valid draft and verify status and search visibility.

#### 2.2.3 Close Job - FR-JOB-03
The system shall allow the owning Employer to close an Open job and shall prevent new applications after the job becomes Closed.

**Verification:** Close an open job and attempt a new application.

### 2.3 Search and Apply
#### 2.3.1 Search Open Jobs - FR-APP-01
The system shall allow a Candidate to search Open jobs by keyword and filter results by location, employment type, and skill.

**Verification:** Execute searches with each supported filter and verify that returned records satisfy the selected criteria.

#### 2.3.2 View Job Details - FR-APP-02
The system shall display the title, employer, description, location, employment type, skills, experience, and closing date for a selected Open job.

**Verification:** Open a job detail page and compare displayed fields with stored job data.

#### 2.3.3 Submit Application - FR-APP-03
The system shall allow an authenticated Candidate to submit one application to an Open job when a valid resume is selected or uploaded.

**Verification:** Submit an application to an Open job with a valid resume and verify one application record is created.

#### 2.3.4 Prevent Duplicate Application - FR-APP-04
The system shall prevent the same Candidate from submitting more than one active application to the same job.

**Verification:** Attempt a second application to the same job and verify that no second record is created.

#### 2.3.5 Application Confirmation - FR-APP-05
The system shall display an application confirmation containing the job title and application identifier within 3 seconds after a successful application submission under normal operating conditions.

**Verification:** Measure elapsed time from successful submission response to confirmation display.

#### 2.3.6 Track Application Status - FR-APP-06
The system shall allow a Candidate to view the current status of each submitted application.

**Verification:** Update an application status and verify that the Candidate sees the current stored status.

### 2.4 Referrals
#### 2.4.1 Submit Referral - FR-REF-01
The system shall allow an authenticated Referrer to submit a candidate referral for an Open job using candidate contact information and an optional referral note.

**Verification:** Submit valid referral data and verify that a referral record is created.

#### 2.4.2 Referral Association - FR-REF-02
The system shall associate each referral with one Referrer, one Candidate or candidate contact record, and one Job.

**Verification:** Inspect the created referral and verify all three associations.

#### 2.4.3 Prevent Duplicate Referral - FR-REF-03
The system shall prevent creation of a second active referral for the same candidate and job combination.

**Verification:** Attempt a duplicate active referral and verify that it is rejected.

### 2.5 Administration and Audit
#### 2.5.1 Suspend User - FR-ADM-01
The system shall allow a Super Admin to suspend an Active user account after a suspension reason is entered.

**Verification:** Suspend an active account and verify status = Suspended.

#### 2.5.2 Restrict Suspended User - FR-ADM-02
The system shall prevent a Suspended user from successfully authenticating until the account is reactivated.

**Verification:** Attempt login with a suspended account.

#### 2.5.3 Audit Administrative Action - FR-ADM-03
The system shall record Super Admin account-status changes with administrator identifier, target user identifier, action, reason, and timestamp.

**Verification:** Perform a suspension and verify all required audit fields are stored.

## 3. Non-Functional / Quality Requirements
### 3.1 Performance - NFR-01
For 95% of job-search requests under a test load of 100 concurrent users, the system shall return the first page of results within 2 seconds.

### 3.2 Usability - NFR-02
At least 90% of first-time test participants shall complete candidate registration and locate the job-search page without facilitator assistance in a controlled usability test of at least 10 participants.

### 3.3 Security - NFR-03
The system shall encrypt browser-to-server traffic using HTTPS with TLS 1.2 or later.

### 3.4 Availability - NFR-04
The production service shall achieve at least 99.5% monthly availability, excluding approved maintenance windows.

### 3.5 Accessibility - NFR-05
The primary registration, search, application, referral, and administration workflows should conform to WCAG 2.1 Level AA.

## 4. Verification Summary
Requirements are verified by functional tests, negative tests, performance tests, usability tests, security configuration review, and audit-record inspection. Traceability to Assignment 5 stories and Gherkin-derived test cases is maintained in `rtm.ods`.
