Feature: Pokemon API - Species and Type resources

  Scenario: Get pokemon species by valid ID
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/pokemon-species/1"
    Then the response status code should be 200
    And the response body should contain "color"
    And the response body should contain "habitat"

  Scenario: Get pokemon species with invalid ID
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/pokemon-species/999999"
    Then the response status code should be 404

  Scenario: Get type by valid name
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/type/fire"
    Then the response status code should be 200
    And the response body should contain "damage_relations"
    And the response body should contain "pokemon"

  Scenario: Get type with invalid name
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/type/invalidtype"
    Then the response status code should be 404
