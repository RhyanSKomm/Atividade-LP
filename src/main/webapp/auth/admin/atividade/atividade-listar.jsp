<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<fmt:setBundle basename="resources.message" />
<c:set var="adminAtivo" value="atividades" scope="request" />
<!doctype html>
<html lang="${empty sessionScope.locale ? 'pt-BR' : sessionScope.locale.language}">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>
<fmt:message key="n2.atividades" /> · <fmt:message key="titulo.portal" />
</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/css/bootstrap.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/admin.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/admin-ui.css">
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
<fmt:message key="n2.atividades" />
</h1>
<p class="admin-page-description">
<fmt:message key="ui.atividadesDescricao" />
</p>
</div>
<div class="ui-heading-actions">
<a class="ui-button" href="${pageContext.request.contextPath}/atividades?acao=novo">
<fmt:message key="atividade.nova" />
</a>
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
<section class="ui-card">
<div class="ui-card-heading">
<div>
<h2>
<fmt:message key="ui.atividadesCadastradas" />
</h2>
<p>
<fmt:message key="ui.linhaDetalhes" />
</p>
</div>
<span class="ui-count">${atividades.size()} <fmt:message key="ui.registros" />
</span>
</div>
<c:choose>
<c:when test="${empty atividades}">
<div class="ui-empty">
<span class="ui-empty-mark" aria-hidden="true">—</span>
<p>
<fmt:message key="ui.semAtividades" />
</p>
</div>
</c:when>
<c:otherwise>
<div class="table-responsive">
<table class="table ui-table">
<thead>
<tr>
<th scope="col">
<fmt:message key="n2.atividades" />
</th>
<th scope="col">
<fmt:message key="atividade.tipo" />
</th>
<th scope="col">
<fmt:message key="n2.status" />
</th>
<th scope="col">
<fmt:message key="ui.datas" />
</th>
<th scope="col" class="text-end">
<fmt:message key="n2.acoes" />
</th>
</tr>
</thead>
<tbody>
<c:forEach items="${atividades}" var="a">
<tr data-row-link>
<td>
<a data-primary-link class="ui-table-main" href="${pageContext.request.contextPath}/public/atividade?id=${a.id}">
<c:out value="${a.titulo}" />
</a>
<span class="ui-table-sub">
<c:out value="${a.descricao}" />
</span>
</td>
<td>
<c:out value="${a.tipo}" />
</td>
<td>
<span class="ui-badge ui-badge-blue">
<c:out value="${a.situacao}" />
</span>
</td>
<td>
<span class="ui-table-main">
<c:out value="${a.dataInicio}" />
</span>
<span class="ui-table-sub">
<c:choose>
<c:when test="${not empty a.dataFim}">
<c:out value="${a.dataFim}" />
</c:when>
<c:otherwise>—</c:otherwise>
</c:choose>
</span>
</td>
<td>
<div class="ui-actions">
<a class="ui-button ui-button-small ui-button-secondary" href="${pageContext.request.contextPath}/atividades?acao=editar&amp;id=${a.id}">
<fmt:message key="ui.editar" />
</a>
<button type="button" class="ui-button ui-button-small ui-button-danger" data-bs-toggle="modal" data-bs-target="#excluirAtividade${a.id}">
<fmt:message key="geral.excluir" />
</button>
</div>
</td>
</tr>
</c:forEach>
</tbody>
</table>
</div>
</c:otherwise>
</c:choose>
</section>
<c:forEach items="${atividades}" var="a">
<div class="modal fade ui-delete-modal" id="excluirAtividade${a.id}" tabindex="-1" aria-labelledby="excluirAtividade${a.id}-titulo" aria-hidden="true">
<div class="modal-dialog modal-dialog-centered">
<div class="modal-content">
<div class="modal-body">
<span class="ui-empty-mark" aria-hidden="true">!</span>
<h2 id="excluirAtividade${a.id}-titulo">
<fmt:message key="ui.excluirAtividade" />
</h2>
<p>
<fmt:message key="ui.excluirAtividadeTexto" /> <strong>
<c:out value="${a.titulo}" />
</strong>.</p>
</div>
<div class="modal-footer">
<button type="button" class="ui-button ui-button-secondary" data-bs-dismiss="modal">
<fmt:message key="geral.cancelar" />
</button>
<a class="ui-button ui-button-danger" href="${pageContext.request.contextPath}/atividades?acao=excluir&amp;id=${a.id}">
<fmt:message key="geral.excluir" />
</a>
</div>
</div>
</div>
</div>
</c:forEach>
<footer class="admin-footer">
<fmt:message key="titulo.portal" /> · IFMS Campus Campo Grande</footer>
</div>
</main>
<script src="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js">
</script>
<script src="${pageContext.request.contextPath}/resources/js/admin-ui.js">
</script>
</body>
</html>