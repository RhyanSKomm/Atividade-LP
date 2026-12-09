package br.edu.ifms.portalrobotica.controller.seguranca;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;

@WebFilter(urlPatterns = {
    "/auth/*", "/estudantes", "/coordenadores", "/atividades", "/participacoes", "/conquistas", "/relatorio", "/periodos"
}, dispatcherTypes = {DispatcherType.REQUEST, DispatcherType.FORWARD})
public class AutenticacaoFilter implements Filter {
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        response.setHeader("Cache-Control", "no-store");
        HttpSession sessao = request.getSession(false);
        try {
            if (!SessaoUtil.validar(sessao)) {
                if (sessao != null) sessao.invalidate();
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            if (!(sessao.getAttribute("coordenadorId") instanceof Long)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }
            chain.doFilter(req, res);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
