package es.ejemplo.coche;

import static org.junit.jupiter.api.Assertions.assertNotNull;

import java.math.BigDecimal;
import java.util.Map;
import org.junit.jupiter.api.Test;

class RepartoServiceTest {

    @Test
    void repartoFunciona() {
        var servicio = new RepartoService();
        var resultado = servicio.repartir(
                Map.of("diego", new BigDecimal("300"), "natalia", new BigDecimal("100")),
                new BigDecimal("80"));
        assertNotNull(resultado);
    }
}
