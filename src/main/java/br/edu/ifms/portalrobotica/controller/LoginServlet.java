package br.edu.ifms.portalrobotica.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import br.edu.ifms.portalrobotica.dao.*;
import br.edu.ifms.portalrobotica.model.*;
import br.edu.ifms.portalrobotica.controller.seguranca.SenhaUtil;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setHeader("Cache-Control", "no-store");
        request.getRequestDispatcher("/public/public-login.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setHeader("Cache-Control", "no-store");
        try {
            HttpSession anterior = request.getSession(false);
            Object locale = anterior == null ? null : anterior.getAttribute("locale");
            if (anterior != null) anterior.invalidate();
            if (locale != null) request.getSession().setAttribute("locale", locale);

            String tipo = request.getParameter("tipo");
            if (tipo == null) tipo = "coordenador";
            String email = request.getParameter("email"), senha = request.getParameter("senha");
            Long id = null;
            String hash = null;
            if ("estudante".equals(tipo)) {
                Estudante pessoa = new EstudanteDAO().buscarPorEmail(email);
                if (pessoa != null && pessoa.isAtivo() && SenhaUtil.confere(senha, pessoa.getSenhaHash())) {
                    id = pessoa.getId();
                    hash = pessoa.getSenhaHash();
                }
            } else if ("coordenador".equals(tipo)) {
                Coordenador pessoa = new CoordenadorDAO().buscarPorEmail(email);
                if (pessoa != null && pessoa.isAtivo() && SenhaUtil.confere(senha, pessoa.getSenhaHash())) {
                    id = pessoa.getId();
                    hash = pessoa.getSenhaHash();
                }
            }
            if (id == null) {
                request.setAttribute("erro", true);
                doGet(request, response);
                return;
            }
            HttpSession sessao = request.getSession();
            request.changeSessionId();
            sessao.setAttribute("tipoConta", tipo);
            sessao.setAttribute("estudante".equals(tipo) ? "estudanteId" : "coordenadorId", id);
            sessao.setAttribute("credencial", hash);
            sessao.setMaxInactiveInterval(1200);
            response.sendRedirect(request.getContextPath()
                    + ("estudante".equals(tipo) ? "/minha-conta" : "/estudantes"));
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
