package my.edu.uitm.greencampus.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import my.edu.uitm.greencampus.dao.AdminDao;
import my.edu.uitm.greencampus.model.Admin;
import my.edu.uitm.greencampus.security.Csrf;
import my.edu.uitm.greencampus.security.LoginLimiter;
import my.edu.uitm.greencampus.security.Passwords;
import java.io.IOException;
import java.sql.SQLException;

public final class LoginServlet extends HttpServlet {
    private final AdminDao admins = new AdminDao();
    private final LoginLimiter limiter = new LoginLimiter();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (request.getSession().getAttribute("adminId") != null) {
            WebSupport.redirect(response, request.getContextPath() + "/admin/dashboard");
            return;
        }
        show(request, response, 200, null);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!Csrf.valid(request)) {
            show(request, response, 403, "Your session expired. Please try signing in again.");
            return;
        }
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        username = username == null ? "" : username.strip();
        if (username.isEmpty() || username.length() > 100 || password == null || password.isEmpty()
                || !Passwords.validLength(password)) {
            show(request, response, 400, "Enter a valid username and password.");
            return;
        }
        if (!limiter.allow(request.getRemoteAddr())) {
            response.setHeader("Retry-After", "900");
            show(request, response, 429, "Too many sign-in attempts. Please try again in 15 minutes.");
            return;
        }
        try {
            Admin admin = admins.findByUsername(username);
            boolean matches = Passwords.verify(password, admin == null ? null : admin.passwordHash());
            if (admin == null || !matches || !admin.active()) {
                show(request, response, 401, "Invalid username or password.");
                return;
            }
            limiter.clear(request.getRemoteAddr());
            HttpSession session = request.getSession();
            request.changeSessionId();
            session.setAttribute("adminId", admin.id());
            session.setAttribute("adminUsername", admin.username());
            session.removeAttribute("csrfToken");
            Csrf.token(session);
            WebSupport.redirect(response, request.getContextPath() + "/admin/dashboard");
        } catch (SQLException exception) {
            getServletContext().log("Login database lookup failed; SQL state " + exception.getSQLState());
            show(request, response, 503, "Sign-in is temporarily unavailable. Please try again later.");
        }
    }

    private void show(HttpServletRequest request, HttpServletResponse response, int status, String message)
            throws ServletException, IOException {
        response.setStatus(status);
        request.setAttribute("csrfToken", Csrf.token(request.getSession()));
        request.setAttribute("loginError", message);
        request.getRequestDispatcher("/WEB-INF/views/admin/login.jsp").forward(request, response);
    }
}
