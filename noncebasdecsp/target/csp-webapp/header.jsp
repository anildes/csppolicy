<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- 1. Referencing standard JSTL JARs --%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%-- 2. Import a custom utility from an external JAR (Example: a Security or Config lib) --%>
<%@ page import="java.util.Date" %>
<%-- Example: import com.example.utils.SystemInfo; --%>

<!DOCTYPE html>
<html lang="${not empty param.lang ? param.lang : 'en'}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <%-- Dynamic Title using JSTL Functions to sanitize or format --%>
    <title><c:out value="${fn:toUpperCase('CSP Demo System')}" /></title>

    <!-- External Assets via Context-Aware URL Tag -->
    <link rel="stylesheet" href="<c:url value='/css/main.css'/>">
    <script src="<c:url value='/js/script.js'/>" nonce="${nonce}"></script>

    <!-- Inline Security Check -->
    <script nonce="${nonce}">
        window.cspStatus = {
            timestamp: "<fmt:formatDate value='<%= new Date() %>' pattern='yyyy-MM-dd HH:mm:ss' />",
            active: true
        };
        console.log("CSP Security Nonce Applied: ${nonce}");
    </script>
</head>
<body class="enterprise-theme">
    <header class="navbar">
        <div class="container">
            <h1><c:out value="${appName}" default="CSP Demo App" /></h1>
            
            <%-- Complex logic: Display different nav based on User Role (requires a JAR for session mgmt) --%>
            <nav>
                <c:choose>
                    <c:when test="${not empty userSession}">
                        <span>Welcome, <strong>${fn:escapeXml(userSession.userName)}</strong></span>
                        <a href="<c:url value='/logout'/>">Secure Logout</a>
                    </c:when>
                    <c:otherwise>
                        <a href="<c:url value='/login'/>">Engineer Login</a>
                    </c:otherwise>
                </c:choose>
            </nav>
        </div>
        
        <%-- Metadata row using Formatting JAR --%>
        <div class="system-bar">
            <small>
                Server Time: <fmt:formatDate type="both" dateStyle="short" timeStyle="short" value="<%= new Date() %>" />
                | Region: <c:out value="${fn:trim(systemRegion)}" default="North America" />
            </small>
        </div>
    </header>
    <hr/>