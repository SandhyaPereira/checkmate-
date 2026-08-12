# AI-Assisted SRS Verification Log

## Prompt given to the local LLM
Review the Job Recruitment Portal SRS for ambiguous wording, contradictions, duplicates, unverifiable statements, missing conditions, and inconsistent terminology. Return each finding with the requirement ID and a short reason. Do not rewrite requirements automatically.

## Manual Review of AI Findings

| # | AI Flag | Requirement(s) | BA Decision | Reason / Action |
|---|---|---|---|---|
| 1 | "Valid resume" is undefined. | FR-APP-03 | **Accept** | Added verification expectation that a resume must pass the portal's configured file/type validation. Detailed file rules should be defined in UI/data specifications. |
| 2 | "Normal operating conditions" may be ambiguous. | FR-APP-05 | **Accept** | The 3-second metric is measurable, but the performance test environment/load must be defined in the test plan. |
| 3 | Search performance duplicates application confirmation performance. | NFR-01, FR-APP-05 | **Reject** | They measure different behaviors: job-search response time versus post-submission confirmation display. |
| 4 | "Current status" could be ambiguous because allowed statuses are not listed. | FR-APP-06 | **Accept** | Status values should be maintained as controlled master data (for example Submitted, Under Review, Interview, Rejected, Withdrawn, Hired). |
| 5 | FR-REG-02 and FR-REG-03 are duplicates. | FR-REG-02, FR-REG-03 | **Reject** | FR-REG-02 validates missing fields; FR-REG-03 prevents duplicate identities. They are distinct controls. |
| 6 | "Active referral" is not defined. | FR-REF-03 | **Accept** | The referral lifecycle and terminal statuses should be defined in the data/business-rules specification. |
| 7 | NFR-02 is not testable because "user-friendly" is subjective. | NFR-02 | **Reject** | The final requirement does not use "user-friendly"; it specifies a 90% task-completion metric and a minimum sample size. |
| 8 | NFR-05 uses "should" while other requirements use "shall." | NFR-05 | **Accept** | This is intentional: accessibility is recorded as a desirable baseline recommendation in this exercise. If contractually mandatory, change "should" to "shall." |
| 9 | Employer authorization for editing/closing jobs may be unclear. | FR-JOB-02, FR-JOB-03 | **Accept** | Wording explicitly uses "owning Employer" to prevent one employer from managing another employer's job. |
| 10 | Admin audit logging and general auditability might overlap. | FR-ADM-03 | **Reject** | FR-ADM-03 is a concrete implementation-level functional requirement and is not duplicated by a separate mandatory functional paragraph. |

## Human Verification Summary
The AI was useful for locating terms that need controlled definitions and test-environment details. It also produced false-positive duplicate findings. Every flag was manually checked against the requirement's intent, scope, and verification method before being accepted or rejected.

## Result
Accepted AI findings are treated as review notes, not automatic changes. The SRS remains the BA-owned source of truth.
