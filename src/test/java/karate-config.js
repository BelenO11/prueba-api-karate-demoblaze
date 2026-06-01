function fn() {
  var config = {
    baseUrl: 'https://api.demoblaze.com',
    signupEndpoint: '/signup',
    loginEndpoint: '/login'
  };

  // Configuración de timeouts
  karate.configure('connectTimeout', 10000);
  karate.configure('readTimeout', 10000);

  // Log de entorno
  karate.log('Entorno configurado - Base URL:', config.baseUrl);

  return config;
}
