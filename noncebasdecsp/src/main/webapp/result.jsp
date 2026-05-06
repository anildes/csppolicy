<jsp:include page="header.jsp" />

<h2>${message}</h2>

<!-- Inline JS with nonce -->
<script nonce="${nonce}">
    console.log("Result page script executed");
</script>

<jsp:include page="footer.jsp" />