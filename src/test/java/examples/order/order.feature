Feature: Ciclo de Vida de la Orden prueba de flujo completo: crear, consultar, eliminar y validar eliminación de una orden.
@flujo
  Scenario: Crear, consultar y eliminar una orden
  # Crear orden
    Given url 'https://petstore.swagger.io/v2/store/order'
    And header Content-Type = 'application/json'
    And request
    """
    {
      "id": 1010,
      "petId": 123,
      "quantity": 4,
      "shipDate": "2025-10-06T10:00:00.000Z",
      "status": "placed",
      "complete": true
    }
    """
    When method post
    Then status 200
    And match response.id == 1010
    * def orderId = response.id

    # Consultar orden
    Given url 'https://petstore.swagger.io/v2/store/order/' + orderId
    When method get
    Then status 200
    And match response.id == orderId
    And match response.status == 'placed'

    # Eliminar orden
    Given url 'https://petstore.swagger.io/v2/store/order/' + orderId
    When method delete
    Then status 200
    And print response

    # Validar que orden fue eliminada
    Given url 'https://petstore.swagger.io/v2/store/order/' + orderId
    When method get
    Then status 404
    And print response
