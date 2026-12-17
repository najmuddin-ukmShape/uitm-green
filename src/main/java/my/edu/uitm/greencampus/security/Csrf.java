package my.edu.uitm.greencampus.security;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

public final class Csrf {
    private static final SecureRandom RANDOM = new SecureRandom();

    private Csrf() {
    }

    public static String token(HttpSession session) {
        synchronized (session) {
            String token = (String) session.getAttribute("csrfToken");
            if (token == null) {
                byte[] bytes = new byte[32];
                RANDOM.nextBytes(bytes);
                token = Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
                session.setAttribute("csrfToken", token);
            }
            return token;
        }
    }

    public static boolean valid(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String supplied = request.getParameter("csrfToken");
        String expected = session == null ? null : (String) session.getAttribute("csrfToken");
        return expected != null && supplied != null && supplied.length() == expected.length()
                && MessageDigest.isEqual(expected.getBytes(StandardCharsets.UTF_8), supplied.getBytes(StandardCharsets.UTF_8));
    }
}
