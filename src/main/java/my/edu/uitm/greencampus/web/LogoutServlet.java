package my.edu.uitm.greencampus.web;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import my.edu.uitm.greencampus.security.Csrf;
import java.io.IOException;

public final class LogoutServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        if (!Csrf.valid(request)) {
            response.sendError(403, "Your session expired. Reload the page and try again.");
            return;
        }
        request.getSession(false).invalidate();
        WebSupport.redirect(response, request.getContextPath() + "/login?loggedOut=1");
    }
}
