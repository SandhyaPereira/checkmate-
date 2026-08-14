Feature: Retract application
  Scenario: Retract Submitted application
    Given I own an application with status "Submitted"
    When I choose Retract and confirm
    Then its status should become "Retracted"
    And the record should remain stored
    And actor and timestamp should be audited

  Scenario: Block terminal status
    Given I own an application with status "Rejected"
    When I attempt to retract it
    Then the status should remain "Rejected"

  Scenario: Block unauthorized user
    Given Candidate B is signed in
    And the application belongs to Candidate A
    When Candidate B attempts to retract it
    Then access should be denied
