  Feature: Verificación de Usuarios de lista de PetStore

    Background:
      * url apiPetStore
      * def jsonCreateListUser = read('classpath:examples/jsonD/CreateListUserP.json')
      * def jsonEditUser = read('classpath:examples/jsonD/EditUserP.json')
      * def jsonCreateUser = read('classpath:examples/jsonD/CreateUser.json')
      * def jsonUsuarioIncoreccto = read('classpath:examples/jsonD/UsuarioIncorrecto.json')

    @TEST-01 @happypath
    Scenario: Verificar Creación de lista de usuarios de petStores
      Given path 'user/createWithList'
      And request jsonCreateListUser
      When method post
      Then status 200
      And print response

    @TEST-07 @happypath
    Scenario: Verificar Creación de usuarios de petStores
      Given path 'user'
      And request jsonCreateUser
      When method post
      Then status 200
      And print response

    @TEST-02 @happypath
    Scenario Outline: Verificar busqueda de usuario por nombre de petStore
      Given path 'user/' + '<Namuser>'
      When method get
      Then status 200
      And print response
      Examples:
      |Namuser     |
      |string      |
      |Pedrito     |

    @TEST-03 @happypath
    Scenario Outline: Verificar Editar de usuario por nombre de petStore
      Given path 'user/' + '<nombreU>'
      And request jsonEditUser
      When method put
      Then status 200
      And print response

      Examples:
      |nombreU   |
      |string    |

    @TEST-04 @happypath
    Scenario Outline: Verificar elimnar usuario de PetStore
      Given path 'user/' + '<userName>'
      When method delete
      Then status 200
      And print response

      Examples:
      |userName   |
      |string     |

    @TEST-05 @happypath
    Scenario Outline: Verificar login de user en PetStore
      Given path 'user/login'
      And param username = '<user>'
      And param password = '<pass>'
      When method get
      Then status 200
      And print response

      Examples:
      |user     ||pass    |
      |string   ||string  |

    @TEST-06 @happypath
    Scenario: Verificar logout de user en PetStore
      Given path 'user/logout'
      When method get
      Then status 200
      And print response


    @TEST-08 @unhappypath
    Scenario Outline: Verificar busqueda de usuario por nombre que no existe de petStore
      Given path 'user/' + '<Namuser>'
      When method get
      Then status 404
      And print response
      Examples:
        |Namuser     |
        |Juajo      |
        |MARIA     |


    @TEST-09 @unhappypath
    Scenario: Login con credenciales incorrectas
      Given path 'user/login'
      And param username = 'usuarioInvalido'
      And param password = 'wrongpass'
      When method get
      Then status 200
      And match response.message contains 'logged in'
      And print response

    @TEST-10 @unhappypath
    Scenario: Crear usuario sin username y verificar que no se puede consultar
      Given path 'user'
      And request jsonUsuarioIncoreccto
      When method post
      Then status 200
  # Intentar buscar un username vacío o null
      Given path 'user/' + 'null'
      When method get
      Then status 404


    @TEST-11 @unhappypath
    Scenario: Buscar usuario con nombre inválido en petStore
      Given path 'user', '♣♣♣♣♣♣'
      When method get
      Then status 404
      And print response

    @TEST-12 @unhappypath
    Scenario: Eliminar usuario inexistente en petStore
      Given path 'user', 'ProbandoXD'
      When method delete
      Then status 404
      And print response