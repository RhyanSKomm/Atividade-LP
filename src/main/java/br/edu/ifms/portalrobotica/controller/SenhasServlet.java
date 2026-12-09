package br.edu.ifms.portalrobotica.controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import br.edu.ifms.portalrobotica.dao.*;
import br.edu.ifms.portalrobotica.model.*;
import br.edu.ifms.portalrobotica.controller.seguranca.SenhaUtil;
import java.util.*;
import br.edu.ifms.portalrobotica.controller.seguranca.EmailUtil;
@WebServlet("/senhas") public class SenhasServlet extends HttpServlet  {
    private static final long serialVersionUID=1L;
    protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException {
        response.setHeader("Cache-Control","no-store");
        HttpSession atual=request.getSession(false);
        String tipoConta=request.getParameter("tipo");
        if(tipoConta==null&&atual!=null)tipoConta=(String)atual.getAttribute("tipoConta");
        if(tipoConta==null&&atual!=null&&atual.getAttribute("coordenadorId")!=null)tipoConta="coordenador";
        request.setAttribute("tipoSelecionado",tipoConta);
        request.getRequestDispatcher("/public/public-senhas.jsp").forward(request,response);
    }
    protected void doPost(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession sessao=request.getSession();
        Long ultima=(Long)sessao.getAttribute("ultimaRecuperacao");
        long agora=System.currentTimeMillis();
        if(ultima==null||agora-ultima>60000) {
            sessao.setAttribute("ultimaRecuperacao",agora);
            try  {
                String tipo=request.getParameter("tipo"),email=request.getParameter("email"),destino=null;
                Long id=null;
                if("estudante".equals(tipo)) {
                    Estudante p=new EstudanteDAO().buscarPorEmail(email);
                    if(p!=null&&p.isAtivo()) {
                        id=p.getId();
                        destino=p.getEmail();
                    }
                } else if("coordenador".equals(tipo)) {
                    Coordenador p=new CoordenadorDAO().buscarPorEmail(email);
                    if(p!=null&&p.isAtivo()) {
                        id=p.getId();
                        destino=p.getEmail();
                    }
                }
                if(id!=null) {
                    String token=new RecuperacaoDAO().criar(tipo,id);
                    if(token!=null) {
                        Object idioma=sessao.getAttribute("locale");
                        Locale locale=idioma instanceof Locale?(Locale)idioma:Locale.forLanguageTag(String.valueOf(idioma).replace('_','-'));
                        if(idioma==null)locale=Locale.forLanguageTag("pt-BR");
                        EmailUtil.enviar(destino,token,ResourceBundle.getBundle("resources.message",locale));
                    }
                }
            }catch(Exception e) {
                getServletContext().log("Falha ao solicitar recuperacao de senha");
            }
        }
        response.sendRedirect(request.getContextPath()+"/senhas?enviado=1");
    }
}
