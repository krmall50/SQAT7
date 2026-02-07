Feature: Pokemon API - Pokemon resource

  Scenario: Get pokemon list with default parameters
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/pokemon/"
    Then the response status code should be 200
    And the response should be in JSON format
    And the response body should contain "results"

  Scenario: Get pokemon list with pagination
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/pokemon?limit=20&offset=0"
    Then the response status code should be 200
    And the "results" array length should be 20

  Scenario: Get pokemon by valid ID
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/pokemon/1"
    Then the response status code should be 200
    And the response body should contain "id"
    And the response body should contain "name"
    And the response body should contain "types"

  Scenario: Get pokemon by valid name
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/pokemon/pikachu"
    Then the response status code should be 200
    And the response body should contain "name"
    And the response body value for "name" should be "pikachu"

  Scenario: Get pokemon with invalid ID
    Given the PokeAPI base URL is "https://pokeapi.co/api/v2"
    When I send a GET request to "/pokemon/999999"
    Then the response status code should be 404
