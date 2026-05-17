# Karate API Tests - Library

Automatización de pruebas funcionales e integrales sobre el servicio **https://rahulshettyacademy.com/Library**.

## Endpoints cubiertos

| Método | Endpoint | Descripción |
|--------|----------|-------------|
| POST | `/Addbook.php` | Agregar un libro |
| GET | `/GetBook.php` | Obtener un libro |
| POST | `/DeleteBook.php` | Eliminar un libro |

## Estructura del proyecto

```
src/test/
├── java/com/automation/karate/
│   ├── RunnerTest.java
│   ├── features/
│   │   ├── addbook/addbook.feature
│   │   ├── getbook/getbook.feature
│   │   ├── deletebook/deletebook.feature
│   │   └── integration/integration.feature
│   ├── request/
│   │   └── books.json
│   └── response/
│       ├── addbook-success.json
│       ├── getbook-item.json
│       ├── deletebook-success.json
│       └── error-notfound.json
└── resources/
    ├── karate-config.js
    └── logback-test.xml
```

## Pruebas implementadas

### AddBook
- Agregar libro retorna status 200
- Validación de estructura JSON de respuesta
- Tiempo de respuesta menor a 500 ms
- El campo ID es la concatenación de isbn + aisle
- Aisle no numérico retorna status 500

### GetBook
- Obtener libro existente retorna status 200
- Validación de estructura JSON de respuesta
- Tiempo de respuesta menor a 500 ms
- ID inexistente retorna 404 con mensaje descriptivo

### DeleteBook
- Eliminar libro existente retorna status 200
- Validación de estructura JSON de respuesta
- Tiempo de respuesta menor a 500 ms
- Libro inexistente retorna 404 con mensaje descriptivo

### Integración
- Flujo completo: crear 2 libros → consultar → eliminar → verificar eliminación

## Requisitos

- Java 17
- Maven 3.8+

## Ejecución

```bash
# Todos los tests
JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home mvn clean test

# Un feature específico
JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home mvn test \
  -Dkarate.options="classpath:com/automation/karate/features/addbook/addbook.feature"
```

## Reportes

Los reportes HTML se generan en `target/karate-reports/karate-summary.html` al finalizar la ejecución.
