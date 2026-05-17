Feature: Pruebas integrales - Flujo completo CRUD de la Libreria

  Background:
    * url libraryUrl
    * def schemaAddbook  = read('classpath:com/automation/karate/response/addbook-success.json')
    * def schemaGetItem  = read('classpath:com/automation/karate/response/getbook-item.json')
    * def schemaDelete   = read('classpath:com/automation/karate/response/deletebook-success.json')
    * def schemaNotFound = read('classpath:com/automation/karate/response/error-notfound.json')
    * def books  = read('classpath:com/automation/karate/request/books.json').integration
    * def libro1 = books[0]
    * def libro2 = books[1]

  Scenario: Ciclo completo CRUD de dos libros

    Given path '/Addbook.php'
    And request libro1
    When method POST
    Then status 200
    And match response == schemaAddbook
    And assert responseTime < 500
    And match response.ID == libro1.isbn + libro1.aisle
    * def idLibro1 = response.ID

    Given path '/Addbook.php'
    And request libro2
    When method POST
    Then status 200
    And match response == schemaAddbook
    And assert responseTime < 500
    And match response.ID == libro2.isbn + libro2.aisle
    * def idLibro2 = response.ID

    Given url libraryUrl + '/GetBook.php'
    And param ID = idLibro1
    When method GET
    Then status 200
    And match each response == schemaGetItem
    And assert responseTime < 500

    Given url libraryUrl + '/GetBook.php'
    And param ID = idLibro2
    When method GET
    Then status 200
    And match each response == schemaGetItem
    And assert responseTime < 500

    * url libraryUrl
    Given path '/DeleteBook.php'
    And request { ID: '#(idLibro1)' }
    When method POST
    Then status 200
    And match response == schemaDelete
    And match response.msg == 'book is successfully deleted'
    And assert responseTime < 500

    Given path '/DeleteBook.php'
    And request { ID: '#(idLibro2)' }
    When method POST
    Then status 200
    And match response == schemaDelete
    And match response.msg == 'book is successfully deleted'
    And assert responseTime < 500

    Given url libraryUrl + '/GetBook.php'
    And param ID = idLibro1
    When method GET
    Then status 404
    And match response == schemaNotFound
    And match response.msg contains 'does not exists'

    Given url libraryUrl + '/GetBook.php'
    And param ID = idLibro2
    When method GET
    Then status 404
    And match response == schemaNotFound
    And match response.msg contains 'does not exists'
