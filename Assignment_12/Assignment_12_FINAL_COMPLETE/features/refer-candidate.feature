Feature: Refer a candidate
  Scenario: Submit referral
    Given I am signed in as a referrer
    And the job is open
    When I submit valid candidate details
    Then the referral should be linked to the candidate, job, and referrer
