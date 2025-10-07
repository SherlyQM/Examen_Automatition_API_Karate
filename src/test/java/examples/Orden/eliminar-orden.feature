Feature: Eliminar orden y validar eliminación

  @eliminarOrden @test
  Scenario: Eliminar una orden y validar que no existe

    * def result = call read('classpath:examples/Orden/crear-orden.feature')
    * def orderId = result.response.id
    * print 'Consultando orden con ID:', orderId

    Given url 'https://petstore.swagger.io/v2/store/order/' + orderId
    When method delete
    * def statusCode = responseStatus
    * match [200, 404] contains statusCode
    * print 'Intento de eliminación de orden con ID:', orderId, 'Status:', statusCode

    Given url 'https://petstore.swagger.io/v2/store/order/' + orderId
    When method get
    Then status 404
    * print 'Validación de orden eliminada para ID:', orderId
