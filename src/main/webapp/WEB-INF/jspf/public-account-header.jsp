<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<nav class="navbar navbar-expand-lg navbar-light fixed-top public-navbar">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center gap-3"
           href="${pageContext.request.contextPath}/">
            <span class="public-brand-mark">IF</span>
            <span class="public-brand-title"><fmt:message key="titulo.portal" /></span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#publicMenu" aria-controls="publicMenu"
                aria-expanded="false" aria-label="Menu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="publicMenu">
            <ul class="navbar-nav ms-auto align-items-lg-center gap-lg-2">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/">
                    <fmt:message key="menu.inicio" /></a></li>
                <li class="nav-item"><a class="nav-link"
                    href="${pageContext.request.contextPath}/public/public-sobre.jsp">
                    <fmt:message key="menu.sobre" /></a></li>
                <li class="nav-item"><a class="nav-link"
                    href="${pageContext.request.contextPath}/public/estudantes">
                    <fmt:message key="menu.estudantes" /></a></li>
                <li class="nav-item"><a class="nav-link"
                    href="${pageContext.request.contextPath}/public/atividades">
                    <fmt:message key="menu.atividades" /></a></li>
                <jsp:include page="/WEB-INF/jspf/public-account-nav.jsp" />
                <li class="nav-item dropdown mt-2 mt-lg-0">
                    <button class="btn language-pill dropdown-toggle" type="button"
                            data-bs-toggle="dropdown" aria-expanded="false">
                        <fmt:message key="idioma.selecionar" />
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/idioma?lang=pt">Português</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/idioma?lang=en">English</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/idioma?lang=es">Español</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/idioma?lang=fr">Français</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>
