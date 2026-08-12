# AI PlantUML Round-Trip Notes

## Plain-English flow supplied to the local LLM
A candidate searches for a job, selects an open job, chooses Apply, uploads or selects a resume, and the portal checks the candidate profile, resume validity, and duplicate-application status. If all checks pass, the application is created and the candidate and employer are notified. If validation fails, the user sees an error.

## Example AI-generated PlantUML draft
```plantuml
@startuml
start
:Search job;
:Select job;
if open
  :Upload resume;
  :Validate profile;
  :Validate resume;
  :Check duplicate;
  :Create application;
  :Notify candidate;
  :Notify employer;
else
  :Error;
endif
stop
@enduml
```

## Problems found and corrections
1. **Invalid decision syntax.** `if open` is incomplete. It was corrected to `if (Job open?) then (Yes) ... else (No) ... endif`.
2. **No concurrency.** Profile validation, resume validation, and duplicate checking were sequential. The final source uses `fork`, `fork again`, and `end fork`.
3. **Missing validation gateway.** The draft immediately created an application after the checks. A success/failure decision was added.
4. **Weak error handling.** Generic `Error` was replaced with a user-visible validation-error activity.
5. **Post-submission logic was oversimplified.** The corrected model shows parallel system work after successful submission.
6. **Responsibility was unclear.** Final activity names distinguish candidate actions from portal processing more clearly.

## Conclusion
A local LLM can accelerate a first draft, but the Business Analyst must still validate PlantUML syntax, business rules, decisions, concurrency, and completeness.
