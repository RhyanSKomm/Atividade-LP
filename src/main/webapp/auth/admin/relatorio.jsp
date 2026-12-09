<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<fmt:setBundle basename="resources.message" />
<c:set var="adminAtivo" value="relatorio" scope="request" />
<!doctype html>
<html lang="${empty sessionScope.locale ? 'pt-BR' : sessionScope.locale.language}">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>
<fmt:message key="ui.periodosRelatorios" /> · <fmt:message key="titulo.portal" />
</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/css/bootstrap.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/admin.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/admin-ui.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/relatorio.css">
</head>
<body>
<jsp:include page="/WEB-INF/jspf/n2-admin-header.jsp" />
<main class="admin-main">
<div class="container ui-container">
<header class="ui-page-heading">
<div>
<div class="admin-eyebrow">
<fmt:message key="admin.gestao" />
</div>
<h1 class="admin-page-title">
<fmt:message key="ui.periodosRelatorios" />
</h1>
<p class="admin-page-description">
<fmt:message key="ui.periodosRelatoriosDescricao" />
</p>
</div>
</header>
<c:if test="${not empty erro or param.erro eq '1'}">
<div class="alert alert-danger ui-alert" role="alert">
<fmt:message key="n2.erro" />
</div>
</c:if>
<c:if test="${param.sucesso eq '1'}">
<div class="alert alert-success ui-alert" role="status">
<fmt:message key="n2.sucesso" />
</div>
</c:if>
<c:if test="${erroSelecao}">
<div class="alert alert-warning ui-alert" role="alert"><fmt:message key="ui.selecionePeriodos" /></div>
</c:if>
<section class="ui-card" id="periodos" aria-labelledby="periodos-titulo">
<div class="ui-card-heading">
<div>
<h2 id="periodos-titulo"><fmt:message key="ui.periodosDisponiveis" /></h2>
<p><fmt:message key="ui.periodosRelatoriosAjuda" /></p>
</div>
<span class="ui-count">${periodos.size()} <fmt:message key="ui.registros" /></span>
</div>
<c:choose>
<c:when test="${empty periodos}">
<div class="ui-empty">
<span class="ui-empty-mark" aria-hidden="true">-</span>
<p><fmt:message key="admin.semPeriodos" /></p>
</div>
</c:when>
<c:otherwise>
<form method="get" action="${pageContext.request.contextPath}/relatorio#resultado" id="form-periodos">
<input type="hidden" name="gerar" value="1">
<div class="table-responsive">
<table class="table ui-table ui-period-report-table">
<thead>
<tr>
<th scope="col" class="ui-period-checkbox-cell">
<label class="ui-period-check">
<input type="checkbox" id="selecionar-todos">
<span class="visually-hidden"><fmt:message key="ui.selecionarTodosPeriodos" /></span>
</label>
</th>
<th scope="col"><fmt:message key="n2.ano" /></th>
<th scope="col"><fmt:message key="n2.semestre" /></th>
</tr>
</thead>
<tbody>
<c:forEach items="${periodos}" var="p">
<tr data-period-row class="${periodosIdsSelecionados.contains(p.id) ? 'ui-period-selected' : ''}">
<td class="ui-period-checkbox-cell">
<label class="ui-period-check">
<input type="checkbox" name="periodos" value="${p.id}" ${periodosIdsSelecionados.contains(p.id) ? 'checked' : ''}>
<span class="visually-hidden"><fmt:message key="ui.selecionarPeriodo" /> <c:out value="${p.ano}" /> / <c:out value="${p.semestre}" /></span>
</label>
</td>
<td><strong class="ui-table-main"><c:out value="${p.ano}" /></strong></td>
<td><span class="ui-badge ui-badge-blue"><c:out value="${p.semestre}" /></span></td>
</tr>
</c:forEach>
</tbody>
</table>
</div>
<div class="ui-period-toolbar">
<span class="ui-help" role="status"><strong id="periodos-contagem">${periodosSelecionados.size()}</strong> <fmt:message key="ui.periodosSelecionados" /></span>
<div class="ui-actions">
<button class="ui-button ui-button-secondary" id="limpar-periodos" type="button"><fmt:message key="ui.limparSelecao" /></button>
<button class="ui-button" type="submit"><fmt:message key="ui.gerarRelatorio" /></button>
</div>
</div>
</form>
</c:otherwise>
</c:choose>
</section>
<c:if test="${not empty periodos or consultado}">
<section id="resultado" aria-labelledby="resultado-titulo">
<c:if test="${consultado}">
<header class="ui-report-summary">
<div>
<p class="admin-eyebrow"><fmt:message key="ui.periodosSelecionados" /></p>
<h2 id="resultado-titulo"><fmt:message key="ui.resultadoRelatorio" /></h2>
<div class="ui-chip-list mb-3">
<c:forEach items="${periodosSelecionados}" var="p">
<span class="ui-badge ui-badge-blue"><c:out value="${p.ano}" /> / <c:out value="${p.semestre}" /></span>
</c:forEach>
</div>
<span class="ui-count">${atividades.size()} <fmt:message key="n2.atividades" /></span>
</div>
<a class="ui-button ui-button-secondary" href="#periodos"><fmt:message key="ui.trocarPeriodo" /></a>
</header>
</c:if>
<c:choose>
<c:when test="${not consultado}">
<section class="ui-card">
<div class="ui-empty">
<span class="ui-empty-mark" aria-hidden="true">—</span>
<h2 id="resultado-titulo" class="ui-report-placeholder-title"><fmt:message key="ui.gerarRelatorio" /></h2>
<p><fmt:message key="ui.periodosRelatoriosAjuda" /></p>
</div>
</section>
</c:when>
<c:when test="${empty atividades}">
<section class="ui-card">
<div class="ui-empty">
<span class="ui-empty-mark" aria-hidden="true">—</span>
<p>
<fmt:message key="ui.semAtividadesPeriodos" />
</p>
</div>
</section>
</c:when>
<c:otherwise>
<c:forEach items="${atividades}" var="a">
<article class="ui-card ui-report-card">
<div class="ui-report-heading">
<div>
<h2>
<a href="${pageContext.request.contextPath}/public/atividade?id=${a.id}">
<c:out value="${a.titulo}" />
</a>
</h2>
<p>
<fmt:message key="n2.coordenador" />: <c:out value="${coordenadores[a.id].nome}" />
</p>
</div>
<span class="ui-badge ui-badge-blue">
<c:out value="${a.situacao}" />
</span>
</div>
<div class="ui-report-grid">
<section>
<h3>
<fmt:message key="n2.estudantes" />
</h3>
<c:if test="${empty participantes[a.id]}">
<p class="ui-muted">
<fmt:message key="n2.semEstudantes" />
</p>
</c:if>
<c:forEach items="${participantes[a.id]}" var="p">
<div class="ui-report-item">
<strong>
<c:out value="${p.estudanteNome}" />
</strong>
<c:if test="${not empty p.funcao}">
<p>
<c:out value="${p.funcao}" />
</p>
</c:if>
<c:if test="${not empty p.descricaoContribuicao}">
<p>
<c:out value="${p.descricaoContribuicao}" />
</p>
</c:if>
</div>
</c:forEach>
</section>
<section>
<h3>
<fmt:message key="n2.conquistas" />
</h3>
<c:if test="${empty conquistasPorAtividade[a.id]}">
<p class="ui-muted">
<fmt:message key="n2.semConquistas" />
</p>
</c:if>
<c:forEach items="${conquistasPorAtividade[a.id]}" var="c">
<div class="ui-report-item">
<strong>
<c:out value="${c.titulo}" />
</strong>
<c:if test="${not empty c.data}">
<p>
<c:out value="${c.data}" />
</p>
</c:if>
<c:if test="${not empty c.descricao}">
<p>
<c:out value="${c.descricao}" />
</p>
</c:if>
</div>
</c:forEach>
</section>
</div>
</article>
</c:forEach>
</c:otherwise>
</c:choose>
</section>
</c:if>
<footer class="admin-footer">
<fmt:message key="titulo.portal" /> · IFMS Campus Campo Grande</footer>
</div>
</main>
<script src="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js">
</script>
<script src="${pageContext.request.contextPath}/resources/js/admin-ui.js">
</script>
<script src="${pageContext.request.contextPath}/resources/js/relatorio.js"></script>
</body>
</html>