Feature: Crear orden en PetStore

  @crearOrden @test
  Scenario: Se crea una orden en la tienda de mascotas
    Given url 'https://petstore.swagger.io/v2/store/order'
    And header Content-Type = 'application/json'
    And header User-Agent = 'PostmanRuntime/7.48.0'
    And request
      """
      {
        "id": 0,
        "petId": 0,
        "quantity": 0,
        "shipDate": "2025-10-06T21:44:07.426Z",
        "status": "placed",
        "complete": true
      }
      """
    When method post
    Then status 200
    And print response
    * def orderId = response.id
