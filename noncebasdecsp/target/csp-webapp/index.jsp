<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CSP Demo</title>
</head>

<body>

<jsp:include page="header.jsp" />

<h2>Enter your name</h2>

<form action="home" method="post">
    <input type="text" name="username" />
    <input type="submit" value="Submit" />
</form>

<hr/>

<!-- ===================== -->
<!-- ✅ NONCE‑SAFE SECTION -->
<!-- ===================== -->

<h3>CSP Dashboard</h3>

<jsp:useBean id="now" class="java.util.Date" />
<p>
    Page loaded at:
    <fmt:formatDate value="${now}" pattern="yyyy-MM-dd HH:mm:ss" />
</p>

<!-- ✅ JSTL logic: NO scripts inside choose -->
<c:choose>
    <c:when test="${not empty message}">
        <p><strong>${message}</strong></p>
    </c:when>
    <c:otherwise>
        <p>No message available.</p>
    </c:otherwise>
</c:choose>

<!-- ✅ CSP inline script MUST be outside JSTL control tags -->
<script nonce="${nonce}">
    console.log("CSP nonce validated successfully");
</script>

<jsp:include page="footer.jsp" />

</body>
</html>