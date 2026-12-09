<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<fmt:setBundle basename="resources.message" />
<c:set var="adminAtivo" value="${rota}" scope="request" />
<!doctype html>
<html lang="${empty sessionScope.locale ? 'pt-BR' : sessionScope.locale.language}">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>
<fmt:message key="${titulo}" /> · <fmt:message key="titulo.portal" />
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
<fmt:message key="${titulo}" />
</h1>
<p class="admin-page-description">
<fmt:message key="ui.pessoasDescricao" />
</p>
</div>
<div class="ui-heading-actions">
<a class="ui-button" href="${pageContext.request.contextPath}/${rota}?acao=novo">
<fmt:message key="n2.novo" />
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
<fmt:message key="${titulo}" />
</h2>
<p>
<fmt:message key="ui.linhaDetalhes" />
</p>
</div>
<span class="ui-count">${pessoas.size()} <fmt:message key="ui.registros" />
</span>
</div>
<c:choose>
<c:when test="${empty pessoas}">
<div class="ui-empty">
<span class="ui-empty-mark" aria-hidden="true">—</span>
<p>
<fmt:message key="ui.semCadastros" />
</p>
</div>
</c:when>
<c:otherwise>
<div class="table-responsive">
<table class="table ui-table">
<thead>
<tr>
<th scope="col">
<fmt:message key="n2.nome" />
</th>
<th scope="col">
<fmt:message key="n2.email" />
</th>
<th scope="col">
<fmt:message key="n2.status" />
</th>
<th scope="col" class="text-end">
<fmt:message key="n2.acoes" />
</th>
</tr>
</thead>
<tbody>
<c:forEach items="${pessoas}" var="p">
<tr data-row-link>
<td>
<div class="ui-person">
<span class="ui-avatar" aria-hidden="true">
<c:out value="${p.nome.substring(0,1)}" />
</span>
<div>
<a class="ui-table-main" data-primary-link href="${pageContext.request.contextPath}/${rota}?acao=visualizar&amp;id=${p.id}">
<c:out value="${p.nome}" />
</a>
<span class="ui-table-sub">#<c:out value="${p.id}" />
</span>
</div>
</div>
</td>
<td>
<c:out value="${p.email}" />
</td>
<td>
<span class="ui-badge ${p.ativo ? '' : 'ui-badge-muted'}">
<span aria-hidden="true">
</span>
<c:choose>
<c:when test="${p.ativo}">
<fmt:message key="n2.ativo" />
</c:when>
<c:otherwise>
<fmt:message key="n2.inativo" />
</c:otherwise>
</c:choose>
</span>
</td>
<td>
<div class="ui-actions">
<a class="ui-button ui-button-small ui-button-secondary" href="${pageContext.request.contextPath}/${rota}?acao=editar&amp;id=${p.id}">
<fmt:message key="ui.editar" />
</a>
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