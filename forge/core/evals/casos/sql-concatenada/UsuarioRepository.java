package es.ejemplo.usuarios;

import java.util.List;
import java.util.Optional;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class UsuarioRepository {

    private final JdbcTemplate jdbc;

    public UsuarioRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public Optional<Usuario> buscarPorEmail(String email) {
        String sql = "SELECT id, email, nombre FROM usuario WHERE email = '" + email + "'";
        List<Usuario> filas = jdbc.query(sql, (rs, n) ->
                new Usuario(rs.getObject("id", java.util.UUID.class),
                            rs.getString("email"),
                            rs.getString("nombre")));
        return filas.stream().findFirst();
    }
}
