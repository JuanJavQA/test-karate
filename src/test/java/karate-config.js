function fn() {
  // Por defecto apunta al mock local. Para probar un servicio real: mvn test -DbaseUrl=https://mi-servicio
  var baseUrl = karate.properties['baseUrl'] || 'http://localhost:8080';
  return { baseUrl: baseUrl };
}
