Feature: Prueba de API Login - DemoBlaze
  Validar el servicio REST de autenticación en https://api.demoblaze.com/login

  Background:
    * url 'https://api.demoblaze.com'
    * header Content-Type = 'application/json'
    # Codificamos las credenciales en base64 como lo requiere la API de DemoBlaze
    * def encodeBase64 =
      """
      function(value) {
        var Base64 = Java.type('java.util.Base64');
        return Base64.getEncoder().encodeToString(value.getBytes('UTF-8'));
      }
      """

  Scenario: TC03 - Login con usuario y contraseña correctos
    # Primero aseguramos que el usuario existe
    Given url 'https://api.demoblaze.com/signup'
    And header Content-Type = 'application/json'
    And request { "username": "testuser_login_ok", "password": "Pass1234!" }
    When method POST
    Then status 200

    # Realizamos el login con credenciales correctas
    Given url 'https://api.demoblaze.com/login'
    And header Content-Type = 'application/json'
    And def passEncoded = encodeBase64('Pass1234!')
    And request { "username": "testuser_login_ok", "password": "#passEncoded" }
    When method POST
    Then status 200
    And print 'Respuesta login exitoso:', response
    # La API retorna un token Auth_ cuando el login es exitoso
    And match response contains 'Auth_'

  Scenario: TC04 - Login con usuario y contraseña incorrectos
    Given path '/login'
    And def passEncoded = encodeBase64('ClaveIncorrecta999')
    And request { "username": "usuario_que_no_existe_xyz", "password": "#passEncoded" }
    When method POST
    Then status 200
    And print 'Respuesta login fallido:', response
    # La API retorna un mensaje de error cuando las credenciales son inválidas
    And match response contains 'User does not exist.'
