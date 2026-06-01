Feature: Prueba de API Signup - DemoBlaze
  Validar el servicio REST de registro de usuarios en https://api.demoblaze.com/signup

  Background:
    * url 'https://api.demoblaze.com'
    * header Content-Type = 'application/json'

  Scenario: TC01 - Crear un nuevo usuario exitosamente
    Given path '/signup'
    And request { "username": "testuser_karate_001", "password": "Pass1234!" }
    When method POST
    Then status 200
    And print 'Respuesta signup nuevo usuario:', response
    # La API retorna null o string vacío cuando el registro es exitoso
    And match response == '' || response == null || response contains 'dummy'

  Scenario: TC02 - Intentar crear un usuario ya existente
    # Primero registramos el usuario
    Given path '/signup'
    And request { "username": "testuser_existente", "password": "Pass1234!" }
    When method POST
    Then status 200

    # Intentamos registrar el mismo usuario nuevamente
    Given path '/signup'
    And request { "username": "testuser_existente", "password": "Pass1234!" }
    When method POST
    Then status 200
    And print 'Respuesta usuario duplicado:', response
    # La API retorna un mensaje indicando que el usuario ya existe
    And match response contains 'This user already exist.'
