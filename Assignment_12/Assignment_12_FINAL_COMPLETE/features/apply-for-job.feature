Feature: Apply for a job
  Scenario: Successful application
    Given I am signed in as a candidate
    And the job is open
    And I have a valid resume
    When I confirm my application
    Then exactly one application should be created
    And I should see a submission confirmation

  Scenario: Duplicate application
    Given I already applied to the job
    When I attempt to apply again
    Then a second active application should not be created
