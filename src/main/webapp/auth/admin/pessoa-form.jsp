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
<fmt:message key="ui.formPessoaDescricao" />
</p>
</div>
<div class="ui-heading-actions">
<a class="ui-button ui-button-secondary" href="${pageContext.request.contextPath}/${rota}">
<fmt:message key="n2.voltar" />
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
<div class="ui-two-column">
<form method="post" action="${pageContext.request.contextPath}/${rota}?acao=${empty pessoa.id ? 'novo' : 'editar'}&amp;id=${pessoa.id}" class="ui-card" accept-charset="UTF-8">
<input type="hidden" name="id" value="${pessoa.id}">
<section class="ui-section">
<div class="ui-section-heading">
<h2>
<fmt:message key="ui.dadosPessoais" />
</h2>
<p>
<fmt:message key="ui.dadosPessoaisDescricao" />
</p>
</div>
<div class="ui-grid">
<div class="ui-field">
<label for="nome">
<fmt:message key="n2.nome" />
</label>
<input class="form-control" id="nome" name="nome" type="text" value="<c:out value='${pessoa.nome}' />" required maxlength="150" autocomplete="name">
</div>
<div class="ui-field">
<label for="email">
<fmt:message key="n2.email" />
</label>
<input class="form-control" id="email" name="email" type="email" value="<c:out value='${pessoa.email}' />" required maxlength="254" autocomplete="email">
</div>
<div class="ui-field-wide">
<div class="ui-field">
<label for="minibio">
<fmt:message key="n2.minibio" />
</label>
<textarea class="form-control" id="minibio" name="minibio" rows="4" >
<c:out value="${pessoa.minibio}" />
</textarea>
</div>
</div>
<div class="ui-field-wide">
<div class="ui-field">
<label for="foto">
<fmt:message key="n2.foto" />
</label>
<input class="form-control" id="foto" name="foto" type="url" value="<c:out value='${pessoa.foto}' />" maxlength="255">
</div>
</div>
</div>
</section>
<section class="ui-section">
<div class="ui-section-heading">
<h2>
<fmt:message key="ui.acesso" />
</h2>
</div>
<div class="ui-grid">
<div class="ui-field">
<label for="ativo">
<fmt:message key="n2.status" />
</label>
<select class="form-select" name="ativo" id="ativo">
<option value="true" ${empty pessoa or pessoa.ativo ? 'selected' : ''}>
<fmt:message key="n2.ativo" />
</option>
<option value="false" ${not empty pessoa and not pessoa.ativo ? 'selected' : ''}>
<fmt:message key="n2.inativo" />
</option>
</select>
</div>
<c:if test="${empty pessoa.id}">
<div class="ui-field">
<label for="senha">
<fmt:message key="n2.senhaInicial" />
</label>
<input class="form-control" id="senha" name="senha" type="password"  required minlength="8" autocomplete="new-password">
</div>
</c:if>
</div>
<p class="ui-help">
<fmt:message key="ui.senhaAjuda" />
</p>
</section>
<div class="ui-form-footer">
<a class="ui-button ui-button-secondary" href="${pageContext.request.contextPath}/${rota}">
<fmt:message key="geral.cancelar" />
</a>
<button class="ui-button" type="submit">
<fmt:message key="n2.salvar" />
</button>
</div>
</form>
<aside class="ui-notice">
<strong>
<fmt:message key="ui.historicoTitulo" />
</strong>
<fmt:message key="ui.historicoDescricao" />
</aside>
</div>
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