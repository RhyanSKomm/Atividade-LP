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
<fmt:message key="n2.redefinir" /> · <fmt:message key="titulo.portal" />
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
<fmt:message key="n2.redefinir" />
</h1>
<p class="account-description">
<fmt:message key="ui.redefinirDescricao" />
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
<c:choose>
<c:when test="${valido}">
<form method="post" action="${pageContext.request.contextPath}/redefinir-senha" class="account-form">
<input type="hidden" name="token" value="<c:out value='${param.token}' />">
<div class="ui-field">
<label for="novaSenha">
<fmt:message key="n2.novaSenha" />
</label>
<input class="form-control" id="novaSenha" name="novaSenha" type="password"  required minlength="8" autocomplete="new-password">
</div>
<div class="ui-field">
<label for="confirmacao">
<fmt:message key="n2.confirmacao" />
</label>
<input class="form-control" id="confirmacao" name="confirmacao" type="password"  required minlength="8" autocomplete="new-password">
</div>
<button type="submit" class="account-button">
<fmt:message key="n2.salvar" />
</button>
</form>
</c:when>
<c:otherwise>
<div class="alert alert-warning" role="alert">
<fmt:message key="n2.tokenInvalido" />
</div>
<a class="account-button" href="${pageContext.request.contextPath}/senhas#recuperar">
<fmt:message key="n2.enviarLink" />
</a>
</c:otherwise>
</c:choose>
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