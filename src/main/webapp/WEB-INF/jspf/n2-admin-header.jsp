<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<fmt:setBundle basename="resources.message" />
<nav class="navbar navbar-expand-xl navbar-light fixed-top admin-navbar">
<div class="container">
<a class="ui-brand navbar-brand" href="${pageContext.request.contextPath}/">
<span class="admin-brand-mark">IF</span>
<span class="ui-brand-copy">
<strong>
<fmt:message key="menu.administracao" />
</strong>
<small>
<fmt:message key="titulo.portal" />
</small>
</span>
</a>
<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminMenu" aria-controls="adminMenu" aria-expanded="false" aria-label="<fmt:message key="ui.menu" />">
<span class="navbar-toggler-icon">
</span>
</button>
<div class="collapse navbar-collapse" id="adminMenu">
<ul class="navbar-nav ms-auto ui-nav">
<li class="nav-item">
<a class="nav-link ${adminAtivo eq 'atividades' ? 'active' : ''}" href="${pageContext.request.contextPath}/atividades">
<fmt:message key="n2.atividades" />
</a>
</li>
<li class="nav-item">
<a class="nav-link ${adminAtivo eq 'estudantes' ? 'active' : ''}" href="${pageContext.request.contextPath}/estudantes">
<fmt:message key="n2.estudantes" />
</a>
</li>
<li class="nav-item">
<a class="nav-link ${adminAtivo eq 'coordenadores' ? 'active' : ''}" href="${pageContext.request.contextPath}/coordenadores">
<fmt:message key="n2.coordenadores" />
</a>
</li>
<li class="nav-item">
<a class="nav-link ${adminAtivo eq 'relatorio' ? 'active' : ''}" href="${pageContext.request.contextPath}/relatorio">
<fmt:message key="ui.periodosRelatorios" />
</a>
</li>
<li class="nav-item">
<a class="nav-link" href="${pageContext.request.contextPath}/">
<fmt:message key="ui.portal" /> <span aria-hidden="true">&#8599;</span>
</a>
</li>
<li class="nav-item">
<ul class="navbar-nav ui-nav-tools">
<li class="nav-item dropdown">
<button class="ui-icon-button dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false" aria-label="<fmt:message key="idioma.selecionar" />">${empty sessionScope.locale ? 'PT' : sessionScope.locale.language.toUpperCase()}</button>
<ul class="dropdown-menu dropdown-menu-end">
<li>
<a class="dropdown-item" href="${pageContext.request.contextPath}/idioma?lang=pt">Português</a>
</li>
<li>
<a class="dropdown-item" href="${pageContext.request.contextPath}/idioma?lang=en">English</a>
</li>
<li>
<a class="dropdown-item" href="${pageContext.request.contextPath}/idioma?lang=es">Español</a>
</li>
<li>
<a class="dropdown-item" href="${pageContext.request.contextPath}/idioma?lang=fr">Français</a>
</li>
</ul>
</li>
<li class="nav-item dropdown">
<button class="ui-icon-button dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false" aria-label="<fmt:message key="conta.menu" />">
<svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" aria-hidden="true">
<circle cx="12" cy="8" r="4"/>
<path d="M4 21a8 8 0 0 1 16 0"/>
</svg>
</button>
<ul class="dropdown-menu dropdown-menu-end">
<li>
<a class="dropdown-item" href="${pageContext.request.contextPath}/minha-conta"><fmt:message key="conta.minhaConta" /></a>
</li>
<li>
<a class="dropdown-item" href="${pageContext.request.contextPath}/senhas?tipo=coordenador#alterar">
<fmt:message key="n2.alterarSenha" />
</a>
</li>
<li>
<hr class="dropdown-divider">
</li>
<li>
<form method="post" action="${pageContext.request.contextPath}/logout">
<button class="dropdown-item text-danger" type="submit">
<fmt:message key="login.sair" />
</button>
</form>
</li>
</ul>
</li>
</ul>
</li>
</ul>
</div>
</div>
</nav>