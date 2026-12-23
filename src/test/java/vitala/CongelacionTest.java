package vitala;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import com.intuit.karate.core.MockServer;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class CongelacionTest {

    @Test
    void ejecutarPruebas() {
        MockServer mock = null;
        // Si no se indica -DbaseUrl, se levanta el mock local en un puerto libre.
        if (System.getProperty("baseUrl") == null) {
            mock = MockServer.feature("classpath:vitala/mock-vitala.feature").http(0).build();
            System.setProperty("baseUrl", "http://localhost:" + mock.getPort());
        }
        try {
            Results resultados = Runner.path("classpath:vitala/congelacion.feature").parallel(1);
            assertEquals(0, resultados.getFailCount(), resultados.getErrorMessages());
        } finally {
            if (mock != null) {
                mock.stop();
            }
        }
    }
}
