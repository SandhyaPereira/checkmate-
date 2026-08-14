Feature: Candidate registration
  Scenario: Successful registration
    Given I am a new candidate
    And I enter all mandatory valid details
    When I submit the registration form
    Then my account should be created
    And I should receive a verification message

  Scenario: Duplicate email
    Given an account already exists with my email
    When I register with the same email
    Then a second account should not be created
    And I should see a duplicate-email message
