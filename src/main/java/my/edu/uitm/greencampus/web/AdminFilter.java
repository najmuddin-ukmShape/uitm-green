package my.edu.uitm.greencampus.web;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import my.edu.uitm.greencampus.dao.AdminDao;
import java.io.IOException;
import java.sql.SQLException;

public final class AdminFilter implements Filter {
    private final AdminDao admins = new AdminDao();

    @Override
    public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) servletRequest;
        HttpServletResponse response = (HttpServletResponse) servletResponse;
        HttpSession session = request.getSession(false);
        Long id = session == null ? null : (Long) session.getAttribute("adminId");
        if (id == null) {
            WebSupport.redirect(response, request.getContextPath() + "/login");
            return;
        }
        try {
            if (!admins.isActive(id)) {
                session.invalidate();
                WebSupport.redirect(response, request.getContextPath() + "/login");
                return;
            }
        } catch (SQLException exception) {
            request.getServletContext().log("Admin availability check failed; SQL state " + exception.getSQLState());
            response.setStatus(503);
            request.getRequestDispatcher("/WEB-INF/views/admin/unavailable.jsp").forward(request, response);
            return;
        }
        chain.doFilter(request, response);
    }
}
