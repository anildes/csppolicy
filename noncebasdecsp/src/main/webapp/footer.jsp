<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<hr/>

<footer class="system-footer">
    <div class="footer-container">

        <!-- 1. Copyright (NO scriptlets) -->
        <jsp:useBean id="now" class="java.util.Date" />
        <div class="copyright-section">
            <span>
                &copy;
                <fmt:formatDate value="${now}" pattern="yyyy" />
                <c:out value="${initParam.appName}" default="CSP Demo App"/>
            </span>
        </div>

        <!-- 2. Environment Information -->
        <div class="env-info">
            <c:set var="env" value="${pageContext.request.contextPath}" />
            <strong>Environment:</strong>
            <code>
                <c:out value="${fn:toUpperCase(not empty env ? env : 'ROOT')}" />
            </code>
        </div>

        <!-- 3. Diagnostics (JSTL-safe) -->
        <c:if test="${userRole == 'ADMIN' or userRole == 'ENGINEER'}">
            <div class="debug-panel" style="font-size:0.8em;color:#666;">
                <strong>Diagnostic Hook:</strong>
                <ul>
                    <li>
                        Session ID:
                        <code>
                            <c:out value="${fn:substring(pageContext.session.id, 0, 8)}"/>...
                        </code>
                    </li>
                    <li>
                        Protocol:
                        <code><c:out value="${pageContext.request.scheme}" /></code>
                    </li>
                    <li>
                        Server Node:
                        <code>
                            <c:out value="${pageContext.request.serverName}" />
                        </code>
                    </li>
                </ul>
            </div>
        </c:if>

        <!-- 4. Navigation (correct c:url usage) -->
        <nav class="footer-nav">
            <c:url var="privacyUrl" value="/privacy-policy"/>
            <c:url var="securityUrl" value="/security-logs"/>
            <c:url var="contactUrl" value="/contact"/>

            <a href="${privacyUrl}">Privacy</a> |
            <a href="${securityUrl}">Security Logs</a> |
            <a href="${contactUrl}">Support</a>
        </nav>

    </div>
</footer>

<!-- 5. CSP‑SAFE script loading (STRICT‑DYNAMIC MODEL) -->

<c:choose>
    <c:when test="${config.enableAnalytics}">
        <script nonce="${nonce}">
            import("<c:url value='/js/analytics.js' />");
        </script>
    </c:when>
    <c:otherwise>
        <script nonce="${nonce}">
            import("<c:url value='/js/security-audit.js' />");
        </script>
    </c:otherwise>
</c:choose>