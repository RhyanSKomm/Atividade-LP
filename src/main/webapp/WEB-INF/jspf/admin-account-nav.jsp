<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<fmt:setBundle basename="resources.message" />
<li class="nav-item">
<a class="nav-link" href="${pageContext.request.contextPath}/coordenadores">
<fmt:message key="n2.coordenadores" />
</a>
</li>
<li class="nav-item">
<a class="nav-link" href="${pageContext.request.contextPath}/relatorio">
<fmt:message key="ui.relatorio" />
</a>
</li>
<li class="nav-item">
<a class="nav-link" href="${pageContext.request.contextPath}/senhas#alterar">
<fmt:message key="n2.alterarSenha" />
</a>
</li>
<li class="nav-item">
<form method="post" action="${pageContext.request.contextPath}/logout">
<button class="btn btn-outline-secondary" type="submit">
<fmt:message key="login.sair" />
</button>
</form>
</li>