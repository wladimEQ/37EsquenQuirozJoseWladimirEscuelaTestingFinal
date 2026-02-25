Feature: Automatizar Store de PetStore

  Background:
    * url apiPetStore
    * def jsonOrdenCompraMascota = read('classpath:examples/jsonD/OrdenCompraMascota.json')

  @TEST-01
  Scenario: Verificar el inventario de petStore en la Store
    Given path 'store/inventory'
    When method get
    Then status 200
    And print response

  @TEST-02
  Scenario: Verificar ordenes de compra de mascotas
    Given path 'store/order'
    And request jsonOrdenCompraMascota
    When method post
    Then status 200
    And print response

   @TEST-03
   Scenario Outline: Verificar la busqueda de orden por id
     Given path 'store/order/' + '<idorder>'
     When method get
     Then status 200
     And print response

     Examples:
     |idorder|
     |1      |
     |2      |
     |3      |
     |4      |

    @TEST-04
    Scenario Outline: Verificar eliminar orden de compra
      Given path 'store/order/' + '<idorderD>'
      When method delete
      Then status 200
      And print response

      Examples:
      |idorderD           |
      |9223372036854775242|


