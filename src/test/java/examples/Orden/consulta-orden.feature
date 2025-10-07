Feature: Consultar orden por ID

  @consultarOrden @test
  Scenario: Consultar la orden creada usando

    * def result = call read('classpath:examples/Orden/crear-orden.feature')
    * def orderId = result.response.id
    * print 'Consultando orden con ID:', orderId

    Given url 'https://petstore.swagger.io/v2/store/order/' + orderId
    And header Content-Type = 'application/json'
    When method get
    Then status 200
    And match response.id == orderId
    And print response
