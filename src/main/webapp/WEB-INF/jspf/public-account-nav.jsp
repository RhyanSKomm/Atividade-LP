<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<c:choose>
    <c:when test="${not empty sessionScope.coordenadorId or not empty sessionScope.estudanteId}">
        <li class="nav-item dropdown ms-lg-2 mt-2 mt-lg-0">
            <button class="btn language-pill account-menu-button dropdown-toggle" type="button"
                    data-bs-toggle="dropdown" aria-expanded="false"
                    aria-label="<fmt:message key='conta.menu' />" title="<fmt:message key='conta.menu' />">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24"
                     fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                     stroke-linejoin="round" aria-hidden="true" focusable="false">
                    <circle cx="12" cy="8" r="4" />
                    <path d="M4 21a8 8 0 0 1 16 0" />
                </svg>
            </button>
            <ul class="dropdown-menu dropdown-menu-end">
                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/minha-conta"><fmt:message key="conta.minhaConta" /></a></li>
                <c:if test="${not empty sessionScope.coordenadorId and empty sessionScope.estudanteId}">
                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/estudantes">
                    <fmt:message key="menu.administracao" />
                </a></li>
                </c:if>
                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/senhas?tipo=${empty sessionScope.coordenadorId ? 'estudante' : 'coordenador'}#alterar">
                    <fmt:message key="senha.titulo" />
                </a></li>
                <li>
                    <form method="post" action="${pageContext.request.contextPath}/logout">
                        <button class="dropdown-item" type="submit">
                            <fmt:message key="login.sair" />
                        </button>
                    </form>
                </li>
            </ul>
        </li>
    </c:when>
    <c:otherwise>
        <li class="nav-item ms-lg-2 mt-2 mt-lg-0">
            <a class="btn language-pill account-login-link" href="${pageContext.request.contextPath}/login">
                <fmt:message key="login.entrar" />
            </a>
        </li>
    </c:otherwise>
</c:choose>
