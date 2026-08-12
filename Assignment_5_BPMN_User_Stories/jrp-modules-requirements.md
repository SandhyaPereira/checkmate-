# Assignment 5 - Job Recruitment Portal Module-wise Requirements

## 1. Registration Module
1. The portal shall allow candidates, employers, and referrers to create an account using name, email, password, and role.
2. The system shall validate mandatory fields and email format before creating an account.
3. The system shall prevent duplicate registration using the same email address.
4. The system shall send an account-verification message after registration.
5. The system shall allow users to sign in and sign out securely.
6. The system shall provide a forgot-password and password-reset flow.
7. The system shall allow users to maintain their basic profile details.

## 2. Job Posting Module
1. An employer shall be able to create a job posting with title, description, location, employment type, experience, skills, and closing date.
2. The employer shall be able to save a job as a draft before publishing.
3. The employer shall be able to edit an open job posting.
4. The employer shall be able to close or withdraw a job posting.
5. The system shall record the posting date, owner, and current status.
6. The system shall prevent candidates from applying to closed or expired jobs.

## 3. Search & Apply Module
1. A candidate shall be able to search jobs by keyword, location, skill, and employment type.
2. A candidate shall be able to view job details before applying.
3. A candidate shall be able to upload or select a resume from their profile.
4. A candidate shall be able to submit an application for an open position.
5. The system shall prevent duplicate applications to the same job by the same candidate.
6. The system shall provide an application confirmation after successful submission.
7. A candidate shall be able to view the status of submitted applications.

## 4. Referrals Module
1. A referrer shall be able to search or select an open job.
2. A referrer shall be able to enter a candidate's basic contact details or select an existing candidate.
3. A referrer shall be able to submit a referral with an optional note.
4. The system shall associate the referral with the referrer, candidate, and job.
5. The system shall prevent duplicate active referrals for the same candidate and job.
6. A referrer shall be able to view the status of submitted referrals.

## 5. Admin Module
1. A Super Admin shall be able to view and manage user accounts.
2. A Super Admin shall be able to activate, suspend, or deactivate accounts.
3. A Super Admin shall be able to review flagged or inappropriate job postings.
4. A Super Admin shall be able to configure master data such as job categories and employment types.
5. A Super Admin shall be able to view high-level operational reports and audit activity.
6. Admin actions shall be logged for traceability.

## Cross-cutting Requirements
- Role-based access shall restrict functions to authorized users.
- Personally identifiable information shall be protected in transit and at rest.
- The portal shall display clear validation and error messages.
- Key actions such as registration, job posting, application, and referral submission shall be auditable.
- The web interface shall be responsive and accessible for common desktop and mobile browsers.
