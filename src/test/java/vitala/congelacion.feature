Feature: Congelación de membresía. Reglas de duración y tope anual

  Background:
    * url baseUrl
    * def inicio = java.time.LocalDate.now().plusDays(1).toString()
    * def idUnico = function(){ return 'AFI-' + java.util.UUID.randomUUID() }

  # Riesgo: CRÍTICO. Hallazgo A: el sistema rechaza 60 días. Regla 2.
  Scenario Outline: 2. Duración de una congelación en los límites de 7 y 60 días (<dias> días)
    * def id = idUnico()
    Given path 'afiliados'
    And request { id: '#(id)', diasUsadosAnio: 0 }
    When method post
    Then status 201

    Given path 'afiliados', id, 'congelaciones'
    And request { dias: <dias>, inicio: '#(inicio)' }
    When method post
    Then status <status>
    And match response.codigo == '<codigo>'

    Examples:
      | dias | status | codigo            |
      | 6    | 422    | DURACION_INVALIDA |
      | 7    | 201    | OK                |
      | 60   | 201    | OK                |
      | 61   | 422    | DURACION_INVALIDA |

  # Riesgo: CRÍTICO. Tope de 90 días por año. Regla 2.
  Scenario Outline: 3. Tope anual de 90 días: con 80 usados, pedir <dias> días
    * def id = idUnico()
    Given path 'afiliados'
    And request { id: '#(id)', diasUsadosAnio: 80 }
    When method post
    Then status 201

    Given path 'afiliados', id, 'congelaciones'
    And request { dias: <dias>, inicio: '#(inicio)' }
    When method post
    Then status <status>
    And match response.codigo == '<codigo>'

    Examples:
      | dias | status | codigo              |
      | 10   | 201    | OK                  |
      | 11   | 422    | TOPE_ANUAL_EXCEDIDO |
