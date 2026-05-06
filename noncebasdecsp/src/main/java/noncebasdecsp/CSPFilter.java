package noncebasdecsp;

import java.io.IOException;
import java.security.SecureRandom;
import java.util.Base64;
import javax.servlet.*;
import javax.servlet.http.*;

public class CSPFilter implements Filter {

    private String generateNonce() {
        byte[] nonce = new byte[16];
        new SecureRandom().nextBytes(nonce);
        return Base64.getEncoder().encodeToString(nonce);
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String nonce = generateNonce();

        // Make nonce available to JSPs
        req.setAttribute("nonce", nonce);

        // ✅ CORRECT CSP (nonce + strict-dynamic)
        res.setHeader(
            "Content-Security-Policy",
            "default-src 'none'; " +
            "script-src 'nonce-" + nonce + "' 'strict-dynamic'; " +
            "style-src 'self'; " +
            "img-src 'self'; " +
            "connect-src 'self'; " +
            "base-uri 'none'; " +
            "object-src 'none'; " +
            "frame-ancestors 'none';"
        );

        chain.doFilter(request, response);
    }
}
