# AI-Assisted User Story Comparison

## Business narrative given to the local LLM
"A Job Recruitment Portal allows candidates to register, search open jobs, apply with a resume, and track application status. Employers create and manage job postings and review applications. Referrers can recommend candidates for jobs. A Super Admin manages users, master data, flagged jobs, and audit activity."

## Example AI-generated draft
1. As a candidate, I want to register, build my profile, search jobs, apply, receive alerts, schedule interviews, and track offers so that I can manage my career.
2. As an employer, I want to post jobs and hire candidates so that I can fill vacancies.
3. As a referrer, I want to recommend people so that they can get jobs.
4. As an admin, I want to manage the whole portal so that it works correctly.
5. As a recruiter, I want to conduct video interviews in the portal so that hiring is faster.
6. As a candidate, I want the portal to automatically rewrite my resume so that I have a better chance of selection.

## BA review of the AI output

| AI draft | Issue found | Improvement |
|---|---|---|
| Candidate manages entire career journey | Too large; violates Small and Estimable aspects of INVEST | Split into registration, search, apply, and status-tracking stories |
| Employer posts jobs and hires candidates | Combines multiple outcomes | Keep job posting separate from application review/hiring decisions |
| Referrer recommends people | Too vague to test | Specify open job, candidate, referral record, and confirmation |
| Admin manages whole portal | Too broad | Split into user management, master data, flagged content, and reporting/audit |
| Recruiter video interviews | Hallucinated actor and capability not present in source requirements | Remove unless stakeholders explicitly approve a Recruiter role and video-interview feature |
| Automatic resume rewrite | Hallucinated feature outside stated scope | Remove from baseline backlog; consider only as a future enhancement if approved |

## Final BA-owned improvements
The final stories in `user-stories.md` were rewritten so that each story:
- has one primary actor and one business goal;
- produces clear user or business value;
- is small enough for estimation and prioritization;
- does not invent actors or capabilities absent from the module requirements;
- has testable behavior;
- can receive Gherkin acceptance criteria where needed.

## Gaps the AI missed
The AI draft did not explicitly identify:
- duplicate application prevention;
- duplicate referral prevention;
- account suspension and audit logging;
- closed/expired-job validation;
- job draft/publish lifecycle;
- role-based authorization.

## Conclusion
The local LLM is useful for generating a first-pass backlog, but a Business Analyst must validate the output against approved scope, split oversized stories, remove hallucinated features, clarify actors and outcomes, and add acceptance criteria.
