package br.edu.ifms.portalrobotica.controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import br.edu.ifms.portalrobotica.dao.*;
import br.edu.ifms.portalrobotica.model.*;
@WebServlet("/participacoes")
public class ParticipacaoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            String id = request.getParameter("atividadeId");
            if (id == null || id.isBlank()) {
                response.sendRedirect(request.getContextPath() + "/atividades");
                return;
            }
            response.sendRedirect(request.getContextPath() + "/atividades?acao=editar&secao=participantes&id=" + Long.parseLong(id));
        } catch (NumberFormatException e) { response.sendError(400); }
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        Long atividade;
        try { atividade = Long.parseLong(request.getParameter("atividadeId")); }
        catch (NumberFormatException e) { response.sendError(400); return; }
        String resultado = "sucesso=1";
        try {
            Long estudante = Long.parseLong(request.getParameter("estudanteId"));
            ParticipacaoDAO dao = new ParticipacaoDAO();
            String acao = request.getParameter("acao");
            if ("excluir".equals(acao)) {
                dao.excluir(estudante, atividade);
            } else {
                String funcao = request.getParameter("funcao");
                if (funcao != null && funcao.length() > 100) throw new IllegalArgumentException();
                Participacao p = new Participacao(estudante, atividade, funcao, request.getParameter("descricaoContribuicao"));
                if ("editar".equals(acao)) dao.atualizar(p);
                else {
                    Estudante pessoa = new EstudanteDAO().buscarPorId(estudante);
                    if (pessoa == null || !pessoa.isAtivo()) throw new IllegalArgumentException();
                    dao.inserir(p);
                }
            }
        } catch (IllegalArgumentException | java.sql.SQLException e) { resultado = "erro=1"; }
        catch (Exception e) { throw new ServletException(e); }
        response.sendRedirect(request.getContextPath() + "/atividades?acao=editar&id=" + atividade + "&secao=participantes&" + resultado);
    }
}
