package br.edu.ifms.portalrobotica.controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import br.edu.ifms.portalrobotica.dao.*;
import br.edu.ifms.portalrobotica.model.*;
import br.edu.ifms.portalrobotica.controller.seguranca.SenhaUtil;
@WebServlet("/alterar-senha") public class AlterarSenhaServlet extends HttpServlet  {
    private static final long serialVersionUID=1L;
    protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException  {
        response.setHeader("Cache-Control","no-store");
        HttpSession atual=request.getSession(false);
        String tipoConta=request.getParameter("tipo");
        if(tipoConta==null&&atual!=null)tipoConta=(String)atual.getAttribute("tipoConta");
        if(tipoConta==null&&atual!=null&&atual.getAttribute("coordenadorId")!=null)tipoConta="coordenador";
        request.setAttribute("tipoSelecionado",tipoConta);
        request.getRequestDispatcher("/public/public-alterar-senha.jsp").forward(request,response);
    }
    protected void doPost(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException  {
        request.setCharacterEncoding("UTF-8");
        try  {
            String nova=request.getParameter("novaSenha"),atual=request.getParameter("senhaAtual"),email=request.getParameter("email"),tipo=request.getParameter("tipo");
            if(!SenhaUtil.valida(nova)||!nova.equals(request.getParameter("confirmacao"))||nova.equals(atual))throw new IllegalArgumentException();
            boolean ok=false;
            Long id=null;
            if("coordenador".equals(tipo)) {
                Coordenador p=new CoordenadorDAO().buscarPorEmail(email);
                if(p!=null&&p.isAtivo()&&SenhaUtil.confere(atual,p.getSenhaHash())) {
                    id=p.getId();
                    ok=new CoordenadorDAO().alterarSenha(id,p.getSenhaHash(),SenhaUtil.gerarHash(nova));
                }
            } else if("estudante".equals(tipo)) {
                Estudante p=new EstudanteDAO().buscarPorEmail(email);
                if(p!=null&&p.isAtivo()&&SenhaUtil.confere(atual,p.getSenhaHash())) {
                    id=p.getId();
                    ok=new EstudanteDAO().alterarSenha(id,p.getSenhaHash(),SenhaUtil.gerarHash(nova));
                }
            }
            if(!ok)throw new IllegalArgumentException();
            HttpSession s=request.getSession(false);
            if(s!=null&&id!=null&&id.equals(s.getAttribute("coordenador".equals(tipo)?"coordenadorId":"estudanteId")))s.invalidate();
            response.sendRedirect(request.getContextPath()+"/alterar-senha?sucesso=1");
        } catch(IllegalArgumentException e) {
            request.setAttribute("erro",true);
            doGet(request,response);
        }catch(Exception e) {
            throw new ServletException(e);
        }
    }
}
