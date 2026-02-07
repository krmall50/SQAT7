Feature: Pokemon API - Moves and Abilities resources

  Scenario: Get ability by valid ID
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/ability/65"
    Then the response status code should be 200
    And the response body should contain "name"
    And the response body should contain "effect_entries"

  Scenario: Get move by valid ID
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/move/15"
    Then the response status code should be 200
    And the response body should contain "accuracy"
    And the response body should contain "power"
    And the response body should contain "pp"

  Scenario: Unsupported HTTP method POST on pokemon endpoint
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a POST request to "/pokemon/" with any JSON body
    Then the response status code should be 404 or 405

  Scenario: Boundary test with negative offset
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/pokemon?limit=20&offset=-10"
    Then the response status code should be 200 or 400
    And the response should be in JSON format
