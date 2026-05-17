Feature: Pruebas funcionales - Eliminar libro (POST /DeleteBook.php)

  Background:
    * url libraryUrl
    * def schemaExito = read('classpath:com/automation/karate/response/deletebook-success.json')

  Scenario Outline: Eliminar libro existente - <name>
    * def payload = { name: '<name>', isbn: '<isbn>', aisle: '<aisle>', author: '<author>' }
    Given path '/Addbook.php'
    And request payload
    When method POST
    Then status 200
    * def bookId = response.ID
    Given path '/DeleteBook.php'
    And request { ID: '#(bookId)' }
    When method POST
    Then status 200
    And match response == schemaExito
    And match response.msg == 'book is successfully deleted'
    And assert responseTime < 500

    Examples:
      | name                     | isbn           | aisle | author       |
      | The Pragmatic Programmer | 978-0201633610 | 305   | David Thomas |
      | Design Patterns          | 978-0201633612 | 401   | Gang of Four |

  Scenario: Eliminar libro inexistente retorna 404
    * def schemaError = read('classpath:com/automation/karate/response/error-notfound.json')
    Given path '/DeleteBook.php'
    And request { ID: 'ID-INEXISTENTE-888' }
    When method POST
    Then status 404
    And match response == schemaError
    And match response.msg contains 'doesnt exists'
