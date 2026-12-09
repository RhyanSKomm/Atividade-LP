package br.edu.ifms.portalrobotica.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import br.edu.ifms.portalrobotica.dao.*;
import br.edu.ifms.portalrobotica.model.*;

@WebServlet("/relatorio")
public class RelatorioServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<PeriodoLetivo> periodos = new PeriodoLetivoDAO().listar();
            Set<Long> ids = new LinkedHashSet<>();
            String[] valores = request.getParameterValues("periodos");
            String ano = request.getParameter("ano");
            String semestre = request.getParameter("semestre");

            if (valores != null) {
                for (String valor : valores) {
                    long id = Long.parseLong(valor);
                    if (id <= 0) throw new IllegalArgumentException();
                    ids.add(id);
                }
            } else if (ano != null || semestre != null) {
                if (ano == null || semestre == null) throw new IllegalArgumentException();
                int a = Integer.parseInt(ano), s = Integer.parseInt(semestre);
                if (a < 1900 || a > 9999 || s < 1 || s > 2) throw new IllegalArgumentException();
                for (PeriodoLetivo periodo : periodos) {
                    if (periodo.getAno() == a && periodo.getSemestre() == s) ids.add(periodo.getId());
                }
                if (ids.isEmpty()) throw new IllegalArgumentException();
            }

            List<PeriodoLetivo> selecionados = new ArrayList<>();
            for (PeriodoLetivo periodo : periodos) {
                if (ids.contains(periodo.getId())) selecionados.add(periodo);
            }
            if (selecionados.size() != ids.size()) throw new IllegalArgumentException();

            request.setAttribute("periodos", periodos);
            request.setAttribute("periodosIdsSelecionados", ids);
            request.setAttribute("periodosSelecionados", selecionados);
            request.setAttribute("erroSelecao", "1".equals(request.getParameter("gerar")) && ids.isEmpty());

            if (!ids.isEmpty()) {
                List<Atividade> atividades = new AtividadeDAO().listarPorPeriodos(new ArrayList<>(ids));
                Map<Long, List<Participacao>> participantes = new HashMap<>();
                Map<Long, List<Conquista>> conquistas = new HashMap<>();
                Map<Long, Coordenador> coordenadores = new HashMap<>();
                for (Atividade atividade : atividades) {
                    Long id = atividade.getId();
                    participantes.put(id, new ParticipacaoDAO().listarPorAtividade(id));
                    conquistas.put(id, new ConquistaDAO().listarPorAtividade(id));
                    coordenadores.put(id, new CoordenadorDAO().buscarPorId(atividade.getCoordenadorId()));
                }
                request.setAttribute("atividades", atividades);
                request.setAttribute("participantes", participantes);
                request.setAttribute("conquistasPorAtividade", conquistas);
                request.setAttribute("coordenadores", coordenadores);
                request.setAttribute("consultado", true);
            }
            request.getRequestDispatcher("/auth/admin/relatorio.jsp").forward(request, response);
        } catch (IllegalArgumentException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
