<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<fmt:setBundle basename="resources.message" />
<!doctype html>
<html lang="${empty sessionScope.locale ? 'pt-BR' : sessionScope.locale.language}">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>
<fmt:message key="n2.entrar" /> · <fmt:message key="titulo.portal" />
</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/css/bootstrap.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/public.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/account.css">
</head>
<body>
<div class="ambient-background">
</div>
<jsp:include page="/WEB-INF/jspf/public-account-header.jsp" />
<main class="account-main">
<div class="account-shell">
<aside class="account-story">
<div class="lab-kicker">IFMS · CAMPUS CAMPO GRANDE</div>
<span class="account-brand-symbol" aria-hidden="true">IF<span>
</span>
</span>
<h2>
<fmt:message key="ui.contaTitulo" />
</h2>
<p>
<fmt:message key="ui.contaDescricao" />
</p>
<div class="account-story-footer">
<span class="account-dot">
</span>
<fmt:message key="ui.acessoSeguro" />
</div>
</aside>
<section class="account-panel">
<div class="lab-kicker">
<fmt:message key="ui.portal" />
</div>
<h1 class="account-title">
<fmt:message key="n2.entrar" />
</h1>
<p class="account-description">
<fmt:message key="ui.loginDescricao" />
</p>
<c:if test="${not empty erro}">
<div class="alert alert-danger" role="alert">
<fmt:message key="n2.erro" />
</div>
</c:if>
<c:if test="${param.sucesso eq '1'}">
<div class="alert alert-success" role="status">
<fmt:message key="n2.sucesso" />
</div>
</c:if>
<form method="post" action="${pageContext.request.contextPath}/login" class="account-form">
<div class="ui-field">
<label for="tipo-login"><fmt:message key="n2.tipoConta" /></label>
<select class="form-select" name="tipo" id="tipo-login">
<option value="coordenador" ${param.tipo ne 'estudante' ? 'selected' : ''}><fmt:message key="n2.coordenador" /></option>
<option value="estudante" ${param.tipo eq 'estudante' ? 'selected' : ''}><fmt:message key="n2.estudante" /></option>
</select>
</div>
<div class="ui-field">
<label for="email">
<fmt:message key="n2.email" />
</label>
<input class="form-control" id="email" name="email" type="email" value="<c:out value='${param.email}' />" required maxlength="254" autocomplete="username">
</div>
<div class="ui-field">
<label for="senha">
<fmt:message key="n2.senha" />
</label>
<input class="form-control" id="senha" name="senha" type="password"  required autocomplete="current-password">
</div>
<a class="account-forgot" href="${pageContext.request.contextPath}/senhas#recuperar">
<fmt:message key="n2.esqueci" />
</a>
<button type="submit" class="account-button">
<fmt:message key="n2.entrar" /> <span aria-hidden="true">&#8594;</span>
</button>
</form>
<div class="account-note">
<fmt:message key="n2.cadastroInfo" />
</div>
<a class="account-back" href="${pageContext.request.contextPath}/">
<span aria-hidden="true">&#8592;</span> <fmt:message key="ui.voltarPortal" />
</a>
</section>
</div>
</main>
<script src="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js">
</script>
<script src="${pageContext.request.contextPath}/resources/js/account.js">
</script>
</body>
</html>