Feature: Publish a job
  Scenario: Publish valid job
    Given I am signed in as an employer
    And all mandatory job fields are complete
    When I select Publish
    Then the job status should become "Open"
    And candidates should be able to find it
