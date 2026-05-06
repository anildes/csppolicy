package noncebasdecsp;

import java.io.IOException;
import java.security.SecureRandom;
import java.util.Arrays;
import java.util.Base64;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class HomeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Original logic
        String name = request.getParameter("username");
        request.setAttribute("message", "Hello " + name);

        // Resources for JSTL
        List<String> resources = Arrays.asList(
                "dynamic-js",
                "csp-bootstrap",
                "user-input"
        );
        request.setAttribute("resources", resources);

        // CSP nonce
        String nonce = generateNonce();
        request.setAttribute("nonce", nonce);

        // CSP header
        response.setHeader(
                "Content-Security-Policy",
                "default-src 'none'; " +
                "script-src 'nonce-" + nonce + "' 'strict-dynamic'; " +
                "object-src 'none'; " +
                "base-uri 'none'; " +
                "frame-ancestors 'none'; " +
                "img-src 'self'; " +
                "style-src 'self'; " +
                "connect-src 'self';"
        );

        RequestDispatcher rd = request.getRequestDispatcher("result.jsp");
        rd.forward(request, response);
    }

    private String generateNonce() {
        byte[] bytes = new byte[16];
        new SecureRandom().nextBytes(bytes);
        return Base64.getEncoder().encodeToString(bytes);
    }
}