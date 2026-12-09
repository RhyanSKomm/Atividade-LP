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
<title><fmt:message key="conta.minhaConta" /> | <fmt:message key="titulo.portal" /></title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/css/bootstrap.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/public.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/account.css">
</head>
<body>
<div class="ambient-background"></div>
<jsp:include page="/WEB-INF/jspf/public-account-header.jsp" />
<main class="account-main">
<div class="account-shell">
<aside class="account-story">
<div class="lab-kicker">IFMS | CAMPUS CAMPO GRANDE</div>
<h2><fmt:message key="ui.contaTitulo" /></h2>
<p><fmt:message key="ui.contaDescricao" /></p>
</aside>
<section class="account-panel">
<h1 class="account-title"><fmt:message key="conta.minhaConta" /></h1>
<p class="account-description"><fmt:message key="conta.conectado" /></p>
<dl class="account-profile">
<dt><fmt:message key="n2.nome" /></dt><dd><c:out value="${conta.nome}" /></dd>
<dt><fmt:message key="n2.email" /></dt><dd><c:out value="${conta.email}" /></dd>
<dt><fmt:message key="n2.tipoConta" /></dt>
<dd><c:choose><c:when test="${contaEstudante}"><fmt:message key="n2.estudante" /></c:when><c:otherwise><fmt:message key="n2.coordenador" /></c:otherwise></c:choose></dd>
</dl>
<c:url var="alterarSenhaUrl" value="/senhas"><c:param name="tipo" value="${contaEstudante ? 'estudante' : 'coordenador'}" /></c:url>
<a class="account-button" href="<c:out value='${alterarSenhaUrl}' />#alterar"><fmt:message key="n2.alterarSenha" /></a>
<div class="account-switch">
<c:choose>
<c:when test="${contaEstudante}">
<a href="${pageContext.request.contextPath}/public/estudante?id=${conta.id}"><fmt:message key="conta.verPerfil" /></a>
</c:when>
<c:otherwise><a href="${pageContext.request.contextPath}/estudantes"><fmt:message key="menu.administracao" /></a></c:otherwise>
</c:choose>
</div>
<form method="post" action="${pageContext.request.contextPath}/logout" class="account-switch">
<button class="btn btn-outline-secondary" type="submit"><fmt:message key="login.sair" /></button>
</form>
<a class="account-back" href="${pageContext.request.contextPath}/"><fmt:message key="ui.voltarPortal" /></a>
</section>
</div>
</main>
<script src="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
