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
<fmt:message key="ui.detalhesPessoa" />
</p>
</div>
<div class="ui-heading-actions">
<a class="ui-button ui-button-secondary" href="${pageContext.request.contextPath}/${rota}">
<fmt:message key="n2.voltar" />
</a>
<a class="ui-button" href="${pageContext.request.contextPath}/${rota}?acao=editar&amp;id=${pessoa.id}">
<fmt:message key="ui.editar" />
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
<div class="ui-person">
<span class="ui-avatar" aria-hidden="true">
<c:out value="${pessoa.nome.substring(0,1)}" />
</span>
<h2>
<c:out value="${pessoa.nome}" />
</h2>
</div>
<span class="ui-badge ${pessoa.ativo ? '' : 'ui-badge-muted'}">
<span aria-hidden="true">
</span>
<c:choose>
<c:when test="${pessoa.ativo}">
<fmt:message key="n2.ativo" />
</c:when>
<c:otherwise>
<fmt:message key="n2.inativo" />
</c:otherwise>
</c:choose>
</span>
</div>
<div class="ui-card-body">
<dl class="ui-detail-list">
<div>
<dt>
<fmt:message key="n2.email" />
</dt>
<dd>
<c:out value="${pessoa.email}" />
</dd>
</div>
<div>
<dt>
<fmt:message key="n2.status" />
</dt>
<dd>
<c:choose>
<c:when test="${pessoa.ativo}">
<fmt:message key="n2.ativo" />
</c:when>
<c:otherwise>
<fmt:message key="n2.inativo" />
</c:otherwise>
</c:choose>
</dd>
</div>
<div class="ui-field-wide">
<dt>
<fmt:message key="n2.minibio" />
</dt>
<dd>
<c:choose>
<c:when test="${not empty pessoa.minibio}">
<c:out value="${pessoa.minibio}" />
</c:when>
<c:otherwise>—</c:otherwise>
</c:choose>
</dd>
</div>
</dl>
</div>
</section>
<c:if test="${rota eq 'estudantes'}">
<a class="ui-button ui-button-secondary" href="${pageContext.request.contextPath}/public/estudante?id=${pessoa.id}">
<fmt:message key="ui.perfilPublico" />
</a>
</c:if>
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