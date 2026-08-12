# Assignment 5 - User Stories, INVEST Review, and Gherkin Acceptance Criteria

## Epic A - Job Recruitment Portal: Registration

### JRP-01 Candidate registration - 3 points
**User story:** As a candidate, I want to create an account so that I can apply for jobs and track my applications.

**INVEST check:** Independent - yes; Negotiable - implementation details are open; Valuable - enables candidate participation; Estimable - clear registration scope; Small - one registration outcome; Testable - success and validation rules can be verified.

#### Acceptance criteria
```gherkin
Scenario: Successful candidate registration
  Given I am a new candidate on the registration page
  And I enter valid required details
  When I submit the registration form
  Then my candidate account should be created
  And I should receive a verification message

Scenario: Duplicate email is rejected
  Given an account already exists with my email address
  When I try to register using the same email address
  Then the system should not create another account
  And I should see a clear duplicate-email message
```

## Epic B - Job Recruitment Portal: Job Posting

### JRP-02 Publish a job - 5 points
**User story:** As an employer, I want to publish a job opening so that qualified candidates can discover and apply for it.

**INVEST check:** Independent - yes; Negotiable - field layout can vary; Valuable - creates recruitable demand; Estimable - known fields and validation; Small - limited to publishing one job; Testable - published state and visibility can be verified.

#### Acceptance criteria
```gherkin
Scenario: Employer publishes a valid job
  Given I am signed in as an employer
  And I have entered all mandatory job details
  When I select Publish
  Then the job should have status "Open"
  And candidates should be able to find it in job search
```

## Epic C - Job Recruitment Portal: Search & Apply

### JRP-03 Search open jobs - 3 points
**User story:** As a candidate, I want to search open jobs using keywords and filters so that I can quickly find relevant opportunities.

**INVEST check:** Independent - yes; Negotiable - ranking and filter design may evolve; Valuable - improves discovery; Estimable - bounded search fields; Small - search only; Testable - result filtering can be verified.

### JRP-04 Apply for a job - 5 points
**User story:** As a candidate, I want to submit my resume for an open job so that the employer can consider me for the position.

**INVEST check:** Independent - mostly; Negotiable - resume-selection design may vary; Valuable - core recruitment outcome; Estimable - clear workflow; Small - one application; Testable - submission and confirmation are verifiable.

#### Acceptance criteria
```gherkin
Scenario: Candidate applies successfully
  Given I am signed in as a candidate
  And the selected job is open
  And I have a valid resume
  When I confirm my application
  Then the system should create one application
  And I should see a submission confirmation
  And the employer should be able to view the application

Scenario: Duplicate application is prevented
  Given I have already applied to the selected job
  When I attempt to apply again
  Then a second application should not be created
  And I should see that I have already applied
```

### JRP-05 Track application status - 3 points
**User story:** As a candidate, I want to view the current status of my applications so that I know where I stand in the hiring process.

**INVEST check:** Independent - yes; Negotiable - presentation may vary; Valuable - reduces uncertainty; Estimable - finite statuses; Small - read-only status view; Testable - displayed status can be compared with stored status.

## Epic D - Job Recruitment Portal: Referrals

### JRP-06 Refer a candidate - 5 points
**User story:** As a referrer, I want to refer a candidate to an open job so that the employer can consider a trusted recommendation.

**INVEST check:** Independent - yes; Negotiable - optional note/details can vary; Valuable - supports sourced candidates; Estimable - clear input and association; Small - one referral; Testable - referral record can be verified.

#### Acceptance criteria
```gherkin
Scenario: Submit a referral
  Given I am signed in as a referrer
  And the job is open
  And the candidate information is valid
  When I submit the referral
  Then the referral should be linked to me, the candidate, and the job
  And I should see a referral confirmation
```

## Epic E - Job Recruitment Portal: Administration

### JRP-07 Suspend a user account - 3 points
**User story:** As a Super Admin, I want to suspend a user account so that I can protect the portal from misuse.

**INVEST check:** Independent - yes; Negotiable - reason codes can evolve; Valuable - protects operations; Estimable - simple state transition; Small - one admin action; Testable - suspended users can be prevented from signing in.

#### Acceptance criteria
```gherkin
Scenario: Admin suspends an active account
  Given I am signed in as a Super Admin
  And the selected user account is active
  When I suspend the account with a reason
  Then the account status should become "Suspended"
  And the action should be recorded in the audit log
```

## Epic F - Online Cake Shop: Ordering

### CAKE-01 Browse cakes - 2 points
**User story:** As a customer, I want to browse available cakes with prices and descriptions so that I can choose a suitable cake.

**INVEST check:** Independent - yes; Negotiable - catalog layout is flexible; Valuable - supports purchase decisions; Estimable - straightforward catalog; Small - browse only; Testable - displayed products can be verified.

### CAKE-02 Add cake to cart - 2 points
**User story:** As a customer, I want to add a selected cake and quantity to my cart so that I can prepare my order.

**INVEST check:** Independent - yes; Negotiable - cart interaction can vary; Valuable - builds purchase; Estimable - bounded behavior; Small - one cart action; Testable - cart quantity and amount are verifiable.

### CAKE-03 Place order - 5 points
**User story:** As a customer, I want to place an order with delivery details so that the cake can be prepared and delivered to me.

**INVEST check:** Independent - depends on cart but remains a distinct business outcome; Negotiable - checkout UI can vary; Valuable - creates sale; Estimable - known inputs; Small - checkout submission only; Testable - order creation and confirmation can be verified.

#### Acceptance criteria
```gherkin
Scenario: Place an order with valid information
  Given my cart contains at least one available cake
  And I have entered valid delivery information
  When I confirm the order
  Then the system should create an order number
  And the order should have status "Pending Payment"
```

### CAKE-04 Pay for order - 5 points
**User story:** As a customer, I want to pay securely for my order so that the bakery can accept and prepare it.

**INVEST check:** Independent - payment is separated from ordering; Negotiable - payment provider may vary; Valuable - completes commercial transaction; Estimable - payment success/failure states defined; Small - payment only; Testable - transaction status can be verified.

#### Acceptance criteria
```gherkin
Scenario: Successful payment
  Given I have an unpaid valid order
  When the payment provider confirms my payment
  Then the order should be marked "Paid"
  And I should receive a receipt
```

### CAKE-05 View delivery schedule - 2 points
**User story:** As a customer, I want to view my scheduled delivery window so that I know when to expect my cake.

**INVEST check:** Independent - yes; Negotiable - display format can vary; Valuable - improves customer planning; Estimable - read-only; Small - one schedule view; Testable - displayed window can be matched to order schedule.

---

## Story Splitting Example

### Story that is too large
"As a candidate, I want to manage my entire recruitment journey so that I can get hired."

This is **not** sufficiently Small or Estimable. It mixes registration, profile management, search, application, notifications, interview activity, and status tracking.

### Split stories
1. Register candidate account.
2. Maintain candidate profile.
3. Search open jobs.
4. View job details.
5. Apply for a job.
6. Track application status.

The split stories are easier to estimate, prioritize, test, and deliver independently.

---

## Agile Backlog Grouping Summary

| Epic / Theme | Story IDs | Total Points |
|---|---|---:|
| JRP - Registration | JRP-01 | 3 |
| JRP - Job Posting | JRP-02 | 5 |
| JRP - Search & Apply | JRP-03, JRP-04, JRP-05 | 11 |
| JRP - Referrals | JRP-06 | 5 |
| JRP - Administration | JRP-07 | 3 |
| Cake Shop - Ordering | CAKE-01 to CAKE-05 | 16 |
| **Total** | **12 stories** | **43** |

The backlog can be imported manually into Taiga or OpenProject using the story title, description, epic/theme, priority, and story-point estimate.
