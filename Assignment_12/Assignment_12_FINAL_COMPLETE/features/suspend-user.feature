Feature: Suspend user
  Scenario: Super Admin suspends active user
    Given I am signed in as Super Admin
    And the user is active
    When I suspend the user with a reason
    Then the user should become Suspended
    And the action should be audited
