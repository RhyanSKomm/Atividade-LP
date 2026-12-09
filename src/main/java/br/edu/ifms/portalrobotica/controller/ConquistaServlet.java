package br.edu.ifms.portalrobotica.controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import br.edu.ifms.portalrobotica.dao.*;
import br.edu.ifms.portalrobotica.model.*;
@WebServlet("/conquistas")
public class ConquistaServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            Long id = Long.parseLong(request.getParameter("atividadeId"));
            String editar = request.getParameter("editar");
            String extra = editar == null ? "" : "&conquistaId=" + Long.parseLong(editar);
            response.sendRedirect(request.getContextPath() + "/atividades?acao=editar&secao=conquistas&id=" + id + extra);
        } catch (NumberFormatException e) { response.sendError(400); }
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        Long atividade;
        try { atividade = Long.parseLong(request.getParameter("atividadeId")); }
        catch (NumberFormatException e) { response.sendError(400); return; }
        String resultado = "sucesso=1";
        try {
            ConquistaDAO dao = new ConquistaDAO();
            String id = request.getParameter("id");
            Conquista p = new Conquista();
            p.setAtividadeId(atividade);
            if (id != null && !id.isBlank()) {
                p = dao.buscarPorId(Long.parseLong(id));
                if (p == null || !atividade.equals(p.getAtividadeId())) throw new IllegalArgumentException();
            }
            if ("excluir".equals(request.getParameter("acao"))) {
                if (p.getId() == null) throw new IllegalArgumentException();
                dao.excluir(p.getId());
            } else {
                p.setTitulo(request.getParameter("titulo"));
                p.setDescricao(request.getParameter("descricao"));
                String data = request.getParameter("data");
                p.setData(data == null || data.isBlank() ? null : java.time.LocalDate.parse(data));
                if (p.getTitulo() == null || p.getTitulo().isBlank() || p.getTitulo().length() > 180) throw new IllegalArgumentException();
                dao.salvar(p);
            }
        } catch (IllegalArgumentException | java.sql.SQLException e) { resultado = "erro=1"; }
        catch (Exception e) { throw new ServletException(e); }
        response.sendRedirect(request.getContextPath() + "/atividades?acao=editar&id=" + atividade + "&secao=conquistas&" + resultado);
    }
}
