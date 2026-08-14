Feature: Cake order
  Scenario: Place order
    Given my cart contains an available cake
    When I confirm valid delivery information
    Then an order should be created with status "Pending Payment"

  Scenario: Successful payment
    Given I have an unpaid valid order
    When payment is approved
    Then the order should become "Paid"
    And I should receive a receipt
