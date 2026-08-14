# CR-001 - Candidate Can Retract a Submitted Application

## Business need
Candidates may apply accidentally, accept another job, or decide they no longer want consideration.

## Proposed rules
- Candidate can retract only their own application.
- Allowed statuses: Submitted, Under Review.
- Blocked statuses: Rejected, Closed, Offer Accepted.
- Confirmation is required.
- Application is not deleted.
- Status becomes Retracted.
- Actor and timestamp are audited.
- Employer sees Retracted.
- Concurrent employer/candidate updates must resolve to one consistent state.

## Impact
Scope: new candidate action and employer-visible state.
Requirements: new FR-009; FR-003 lifecycle affected.
Traceability: US-13; TC-CR-009 through TC-CR-013.
Security: ownership/role authorization.
Data: Retracted status and audit data.
Estimate: 8 story points.
Risks: accidental retraction, concurrency, reporting inconsistency.

## Approval workflow
BA logs CR -> Product Owner reviews -> Technical Lead estimates -> QA Lead reviews regression -> Sponsor/Product Owner approves/rejects/defers -> baseline documents updated.

## Scope creep
No implementation begins until impact, estimate, test coverage, and approval are recorded.
