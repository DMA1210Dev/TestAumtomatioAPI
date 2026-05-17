Feature: Pruebas funcionales - Obtener libro (GET /GetBook.php)

  Background:
    * url libraryUrl
    * def schemaExito = read('classpath:com/automation/karate/response/getbook-item.json')

  Scenario Outline: Obtener libro existente - <name>
    * def payload = { name: '<name>', isbn: '<isbn>', aisle: '<aisle>', author: '<author>' }
    Given path '/Addbook.php'
    And request payload
    When method POST
    Then status 200
    * def bookId = response.ID
    Given url libraryUrl + '/GetBook.php'
    And param ID = bookId
    When method GET
    Then status 200
    And match each response == schemaExito
    And assert responseTime < 500
    * url libraryUrl
    Given path '/DeleteBook.php'
    And request { ID: '#(bookId)' }
    When method POST
    Then status 200

    Examples:
      | name            | isbn           | aisle | author        |
      | Design Patterns | 978-0201633612 | 401   | Gang of Four  |
      | Refactoring     | 978-0201485677 | 502   | Martin Fowler |

  Scenario: ID de libro inexistente retorna 404
    * def schemaError = read('classpath:com/automation/karate/response/error-notfound.json')
    Given url libraryUrl + '/GetBook.php'
    And param ID = 'ID-QUE-NO-EXISTE-999'
    When method GET
    Then status 404
    And match response == schemaError
    And match response.msg contains 'does not exists'
