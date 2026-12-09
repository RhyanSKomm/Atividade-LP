package br.edu.ifms.portalrobotica.controller.seguranca;

import java.sql.SQLException;
import java.util.Objects;
import javax.naming.NamingException;
import javax.servlet.http.HttpSession;
import br.edu.ifms.portalrobotica.dao.CoordenadorDAO;
import br.edu.ifms.portalrobotica.dao.EstudanteDAO;
import br.edu.ifms.portalrobotica.model.Coordenador;
import br.edu.ifms.portalrobotica.model.Estudante;

public class SessaoUtil {
    public static boolean validar(HttpSession sessao) throws SQLException, NamingException {
        if (sessao == null) return false;
        Object coordenadorId = sessao.getAttribute("coordenadorId");
        Object estudanteId = sessao.getAttribute("estudanteId");
        Object tipo = sessao.getAttribute("tipoConta");
        Object credencial = sessao.getAttribute("credencial");
        if (credencial == null) return false;

        if ("estudante".equals(tipo) && estudanteId instanceof Long && coordenadorId == null) {
            Estudante pessoa = new EstudanteDAO().buscarPorId((Long) estudanteId);
            return pessoa != null && pessoa.isAtivo() && Objects.equals(pessoa.getSenhaHash(), credencial);
        }
        if ((tipo == null || "coordenador".equals(tipo)) && coordenadorId instanceof Long && estudanteId == null) {
            Coordenador pessoa = new CoordenadorDAO().buscarPorId((Long) coordenadorId);
            return pessoa != null && pessoa.isAtivo() && Objects.equals(pessoa.getSenhaHash(), credencial);
        }
        return false;
    }
}
