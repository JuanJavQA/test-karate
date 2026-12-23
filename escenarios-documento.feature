# language: es
Característica: Congelación de membresía

  # Riesgo: CRÍTICO. Hallazgo B. Supuesto S5.
  Escenario: 1. La Lambda no procesa dos veces la misma congelación
    Dado un afiliado con membresía activa que vence el "2027-01-30"
    Y una congelación de 10 días que empieza el "2027-01-05"
    Cuando la Lambda se ejecuta dos veces el "2027-01-05"
    Entonces la congelación se activa una sola vez
    Y el vencimiento queda en "2027-02-09"

  # Riesgo: CRÍTICO. Hallazgo A. Regla 2. Valores límite.
  Esquema del escenario: 2. Duración de una congelación en los límites de 7 y 60 días
    Dado un afiliado activo, sin pagos pendientes y sin días congelados en el año
    Cuando solicita una congelación de <dias> días que empieza mañana
    Entonces el sistema <resultado> la solicitud

    Ejemplos:
      | dias | resultado |
      | 6    | rechaza   |
      | 7    | acepta    |
      | 60   | acepta    |
      | 61   | rechaza   |

  # Riesgo: CRÍTICO. Regla 2. Supuesto S3. Valores límite.
  Esquema del escenario: 3. Tope anual de 90 días
    Dado un afiliado activo, sin pagos pendientes y con 80 días congelados en el año
    Cuando solicita una congelación de <dias> días que empieza mañana
    Entonces el sistema <resultado> la solicitud

    Ejemplos:
      | dias | resultado |
      | 10   | acepta    |
      | 11   | rechaza   |

  # Riesgo: CRÍTICO. Regla 5. Supuesto S4. Transición de estados.
  Escenario: 4. Terminar antes: días usados, vencimiento y cobro coinciden
    Dado un afiliado que vence el "2027-01-30"
    Y una congelación de 10 días activa desde el "2027-01-05"
    Cuando el afiliado la termina el "2027-01-08", después de usar 4 días
    Entonces los días congelados del año quedan en 4
    Y el vencimiento queda en "2027-02-03"
    Y los cobros se reanudan y el próximo cae en el nuevo vencimiento

  # Riesgo: CRÍTICO. Reglas 1 y 3. Supuesto S2. Tabla de decisión.
  Escenario: 5. Nace una deuda entre pedir y empezar
    Dado un afiliado activo sin pagos pendientes
    Y una congelación pedida el "2027-01-05" para empezar el "2027-01-25"
    Y un cobro sin pagar generado el "2027-01-15"
    Cuando la Lambda se ejecuta el "2027-01-25"
    Entonces la congelación no se activa
    Y los cobros siguen su curso

  # Riesgo: ALTO. Regla 6. Supuesto S6. Transición de estados.
  Escenario: 8a. El asesor no puede aprobar una congelación médica sin soporte
    Dada una solicitud médica pendiente en Salesforce sin documento adjunto
    Cuando el asesor intenta aprobarla
    Entonces la aprobación se rechaza
    Y la congelación no se crea

  # Riesgo: ALTO. Regla 6. Supuesto S6. Transición de estados.
  Escenario: 8b. Aprobación médica después de la fecha de inicio
    Dada una solicitud médica que debía empezar el "2027-01-10"
    Y un documento adjunto
    Cuando el asesor la aprueba el "2027-01-12"
    Entonces la solicitud se rechaza
    Y la congelación no se crea
    Y el afiliado debe pedirla de nuevo con una fecha nueva