Feature: Pruebas funcionales - Agregar libro (POST /Addbook.php)

  Background:
    * url libraryUrl
    * def schemaExito = read('classpath:com/automation/karate/response/addbook-success.json')

  Scenario Outline: Agregar libro exitoso - <name>
    * def payload = { name: '<name>', isbn: '<isbn>', aisle: '<aisle>', author: '<author>' }
    Given path '/Addbook.php'
    And request payload
    When method POST
    Then status 200
    And match response == schemaExito
    And assert responseTime < 500
    And match response.ID == payload.isbn + payload.aisle
    * def bookId = response.ID
    Given path '/DeleteBook.php'
    And request { ID: '#(bookId)' }
    When method POST
    Then status 200

    Examples:
      | name                     | isbn           | aisle | author           |
      | The Pragmatic Programmer | 978-0201633610 | 305   | David Thomas     |
      | Clean Code               | 978-0132350884 | 201   | Robert C. Martin |

  Scenario: Enviar aisle no numerico retorna status 500
    * def payload = read('classpath:com/automation/karate/request/books.json').invalidAisle
    Given path '/Addbook.php'
    And request payload
    When method POST
    Then status 500
