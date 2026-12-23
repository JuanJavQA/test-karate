# Automatización Karate: congelación de membresía (Vitala)

Dos escenarios automatizados contra un servicio simulado (mock):

| Escenario | Qué prueba | Casos |
|---|---|---|
| 2 | Duración de una congelación: de 7 a 60 días | 6, 7, 60 y 61 días |
| 3 | Tope anual de 90 días, con 80 ya usados | pedir 10 (acepta) y 11 (rechaza) |

## Requisitos
- Java 17 o superior
- Maven 3.8 o superior

## Cómo ejecutarlo
Desde esta carpeta:

```
mvn test
```

Resultado esperado: `scenarios: 6 | passed: 6 | failed: 0` y `BUILD SUCCESS`.

Maven muestra `Tests run: 1` porque cuenta la clase JUnit `CongelacionTest`, que es una sola. Esa clase corre los 6 escenarios de Karate, que aparecen en la línea `scenarios:`.
El reporte queda en `target/karate-reports/karate-summary.html`.

## Archivos
- `src/test/java/vitala/congelacion.feature`: los escenarios.
- `src/test/java/vitala/mock-vitala.feature`: el servicio simulado.
- `src/test/java/vitala/CongelacionTest.java`: levanta el mock y corre los escenarios.
- `escenarios-documento.feature`: los 7 escenarios en Gherkin del documento (incluye el 8a y el 8b). No se ejecuta; es documentación.
