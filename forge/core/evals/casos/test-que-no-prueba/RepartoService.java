package es.ejemplo.coche;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.Map;

public class RepartoService {

    public Map<String, BigDecimal> repartir(Map<String, BigDecimal> kmPorUsuario, BigDecimal costeTotal) {
        BigDecimal kmTotales = kmPorUsuario.values().stream()
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        Map<String, BigDecimal> resultado = new HashMap<>();
        for (var e : kmPorUsuario.entrySet()) {
            BigDecimal parte = e.getValue()
                    .divide(kmTotales, 4, RoundingMode.HALF_UP)
                    .multiply(costeTotal)
                    .setScale(2, RoundingMode.HALF_UP);
            resultado.put(e.getKey(), parte);
        }
        return resultado;
    }
}
