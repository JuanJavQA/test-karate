Feature: Mock del servicio de congelación (simula el microservicio)

  Background:
    # Estado en memoria: id de afiliado -> días congelados en el año
    * def usados = {}

  # Crea un afiliado de prueba con los días ya usados en el año
  Scenario: pathMatches('/afiliados') && methodIs('post')
    * eval usados[request.id] = request.diasUsadosAnio
    * def responseStatus = 201
    * def response = { id: '#(request.id)', diasUsadosAnio: '#(request.diasUsadosAnio)' }

  # Solicita una congelación. Reglas: 7 a 60 días por vez, tope de 90 días al año
  Scenario: pathMatches('/afiliados/{id}/congelaciones') && methodIs('post')
    * def id = pathParams.id
    * def dias = request.dias
    * def previos = usados[id] == null ? -1 : usados[id]
    * def codigo = previos < 0 ? 'AFILIADO_NO_EXISTE' : (dias < 7 || dias > 60) ? 'DURACION_INVALIDA' : (previos + dias > 90) ? 'TOPE_ANUAL_EXCEDIDO' : 'OK'
    * def responseStatus = codigo == 'OK' ? 201 : (codigo == 'AFILIADO_NO_EXISTE' ? 404 : 422)
    * eval if (codigo == 'OK') usados[id] = previos + dias
    * def response = { codigo: '#(codigo)', dias: '#(dias)', diasUsadosAnio: '#(usados[id])' }

  Scenario:
    * def responseStatus = 404
    * def response = { codigo: 'RUTA_NO_EXISTE' }
