package br.edu.ifms.portalrobotica.controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import br.edu.ifms.portalrobotica.dao.*;
import br.edu.ifms.portalrobotica.model.*;
import br.edu.ifms.portalrobotica.controller.seguranca.SenhaUtil;
@WebServlet("/coordenadores") public class CoordenadorServlet extends HttpServlet  {
    private static final long serialVersionUID=1L;
    protected void doGet(HttpServletRequest request,HttpServletResponse response) throws ServletException,IOException  {
        try  {
            request.setAttribute("rota","coordenadores");
            request.setAttribute("titulo","n2.coordenadores");
            if ("visualizar".equals(request.getParameter("acao"))) {
                Coordenador p = new CoordenadorDAO().buscarPorId(Long.parseLong(request.getParameter("id")));
                if (p == null) { response.sendError(404); return; }
                request.setAttribute("pessoa", p);
                request.getRequestDispatcher("/auth/admin/pessoa-detalhes.jsp").forward(request, response);
            } else if ("novo".equals(request.getParameter("acao")) || "editar".equals(request.getParameter("acao")))  {
                if("editar".equals(request.getParameter("acao")))  {
                    Coordenador p=new CoordenadorDAO().buscarPorId(Long.parseLong(request.getParameter("id")));
                    if(p==null) {
                        response.sendError(404);
                        return;
                    }
                    request.setAttribute("pessoa",p);
                }
                request.getRequestDispatcher("/auth/admin/pessoa-form.jsp").forward(request,response);
            } else  {
                request.setAttribute("pessoas",new CoordenadorDAO().listar());
                request.getRequestDispatcher("/auth/admin/pessoa-listar.jsp").forward(request,response);
            }
        } catch(NumberFormatException e) {
            response.sendError(400);
        } catch(Exception e) {
            throw new ServletException(e);
        }
    }
    protected void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException,IOException  {
        request.setCharacterEncoding("UTF-8");
        try  {
            Coordenador p=new Coordenador();
            String id=request.getParameter("id");
            if(id!=null&&!id.isBlank()) p.setId(Long.parseLong(id));
            p.setNome(request.getParameter("nome"));
            p.setEmail(request.getParameter("email"));
            p.setMinibio(request.getParameter("minibio"));
            p.setFoto(request.getParameter("foto"));
            p.setAtivo("true".equals(request.getParameter("ativo")));
            if(p.getNome()==null||p.getNome().isBlank()||p.getNome().length()>150||!SenhaUtil.emailValido(p.getEmail())||(p.getFoto()!=null&&p.getFoto().length()>255)) throw new IllegalArgumentException();
            CoordenadorDAO dao=new CoordenadorDAO();
            if(p.getId()==null) {
                String senha=request.getParameter("senha");
                if(!SenhaUtil.valida(senha))throw new IllegalArgumentException();
                p.setSenhaHash(SenhaUtil.gerarHash(senha));
                dao.inserir(p);
            }else {
                dao.atualizar(p);
            }
            response.sendRedirect(request.getContextPath()+"/coordenadores?sucesso=1");
        } catch(IllegalArgumentException|java.sql.SQLException e) {
            request.setAttribute("erro",true);
            doGet(request,response);
        } catch(Exception e) {
            throw new ServletException(e);
        }
    }
}
