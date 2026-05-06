// security-audit.js
// Loaded dynamically via CSP nonce + strict-dynamic

(() => {
    const auditInfo = {
        page: window.location.pathname,
        timestamp: new Date().toISOString(),
        userAgent: navigator.userAgent,
        cspActive: true
    };

    console.group("🔐 CSP Security Audit");
    console.log("Audit timestamp:", auditInfo.timestamp);
    console.log("Page:", auditInfo.page);
    console.log("User Agent:", auditInfo.userAgent);
    console.log("CSP enforced:", auditInfo.cspActive);
    console.groupEnd();

    // Optional visual proof on the page
    const auditBanner = document.createElement("div");
    auditBanner.style.cssText =
        "margin-top:10px;padding:8px;border-left:4px solid #2e7d32;" +
        "background:#e8f5e9;font-size:0.85em;color:#1b5e20;";
    auditBanner.textContent =
        "✅ security-audit.js loaded via CSP nonce + strict-dynamic";

    document.body.appendChild(auditBanner);
})();