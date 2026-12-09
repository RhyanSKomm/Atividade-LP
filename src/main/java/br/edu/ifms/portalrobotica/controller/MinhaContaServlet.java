package br.edu.ifms.portalrobotica.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import br.edu.ifms.portalrobotica.controller.seguranca.SessaoUtil;
import br.edu.ifms.portalrobotica.dao.CoordenadorDAO;
import br.edu.ifms.portalrobotica.dao.EstudanteDAO;

@WebServlet("/minha-conta")
public class MinhaContaServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setHeader("Cache-Control", "no-store");
        HttpSession sessao = request.getSession(false);
        try {
            if (!SessaoUtil.validar(sessao)) {
                if (sessao != null) sessao.invalidate();
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            boolean estudante = "estudante".equals(sessao.getAttribute("tipoConta"));
            Long id = (Long) sessao.getAttribute(estudante ? "estudanteId" : "coordenadorId");
            request.setAttribute("conta", estudante ? new EstudanteDAO().buscarPorId(id) : new CoordenadorDAO().buscarPorId(id));
            request.setAttribute("contaEstudante", estudante);
            request.getRequestDispatcher("/WEB-INF/conta/minha-conta.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
