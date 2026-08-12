# CR-001 - Retract a Submitted Application

## Request
Candidates should be able to retract a submitted application.

## Business Justification
Candidates may apply accidentally, accept another role, or no longer wish to be considered. A controlled retraction gives the employer an accurate pipeline while preserving an audit trail.

## Proposed Rule
An authenticated candidate may retract their own application while its status is `Submitted` or `Under Review`. Retraction is not allowed after a configured terminal/late-stage status such as `Offer Accepted`, `Rejected`, or `Closed`. The user must confirm the action. The system retains the application and records status `Retracted`, timestamp, and actor; it does not physically delete the record.

## Impact Analysis
| Area | Impact |
|---|---|
| Scope | Adds candidate retraction workflow and employer visibility of retracted status. |
| Schedule | Estimated +1 sprint if approved before release hardening; otherwise schedule for next release. |
| Effort / Cost | 8 story points: UI 2, service/rules 3, audit/notification 1, tests 2. No dollar cost asserted without team rates. |
| Requirements / RTM | New FR-009; affects FR-003 application lifecycle. Add US-13 and TC-13A/13B/13C. |
| Design / Data | Add `Retracted` status and retracted_at/retracted_by audit data or equivalent event. |
| Testing | Permission, allowed-status, disallowed-status, confirmation, concurrency, employer view, audit tests. |
| Risk | Medium: accidental retraction, race with employer status update, reporting inconsistencies. |

## RTM Update
| Business Req | Functional Req | User Story | Test Case |
|---|---|---|---|
| BR-06 Candidate control | FR-009 | US-13 | TC-13A valid retract |
| BR-06 Candidate control | FR-009 | US-13 | TC-13B disallowed status |
| BR-05 Auditability | FR-009 | US-13 | TC-13C audit record |

## Mock Approval Workflow
1. BA logs CR and completes impact analysis.
2. Product Owner reviews business value and priority.
3. Tech Lead validates design/effort impact.
4. QA Lead validates test impact.
5. Product Owner/Sponsor approves, rejects, or defers.
6. If approved, baseline SRS/RTM/backlog are updated before implementation.

**Mock decision:** Approved for Sprint 4, subject to regression testing.

## Scope-Creep Control
The team does not add retraction informally during development. The CR identifies the exact behavior, impact, estimate, tests, and approval. Only after approval are the baseline requirements and backlog changed. This makes added scope visible and prevents unplanned work from silently consuming schedule/capacity.
