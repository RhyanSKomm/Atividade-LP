package br.edu.ifms.portalrobotica.controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import br.edu.ifms.portalrobotica.dao.*;
import br.edu.ifms.portalrobotica.model.*;
import br.edu.ifms.portalrobotica.controller.seguranca.SenhaUtil;
@WebServlet("/redefinir-senha") public class RedefinirSenhaServlet extends HttpServlet  {
    private static final long serialVersionUID=1L;
    protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException  {
        response.setHeader("Cache-Control","no-store");
        response.setHeader("Referrer-Policy","no-referrer");
        try  {
            request.setAttribute("valido",new RecuperacaoDAO().valida(request.getParameter("token")));
            request.getRequestDispatcher("/public/public-redefinir-senha.jsp").forward(request,response);
        }catch(Exception e) {
            throw new ServletException(e);
        }
    }
    protected void doPost(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException  {
        request.setCharacterEncoding("UTF-8");
        try  {
            String nova=request.getParameter("novaSenha");
            if(!SenhaUtil.valida(nova)||!nova.equals(request.getParameter("confirmacao")))throw new IllegalArgumentException();
            if(!new RecuperacaoDAO().consumir(request.getParameter("token"),SenhaUtil.gerarHash(nova)))throw new IllegalArgumentException();
            HttpSession sessao=request.getSession(false);
            if(sessao!=null)sessao.invalidate();
            response.sendRedirect(request.getContextPath()+"/login?sucesso=1");
        }catch(IllegalArgumentException e) {
            request.setAttribute("erro",true);
            doGet(request,response);
        }catch(Exception e) {
            throw new ServletException(e);
        }
    }
}
