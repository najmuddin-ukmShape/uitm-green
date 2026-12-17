package my.edu.uitm.greencampus.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import my.edu.uitm.greencampus.dao.VolunteerDao;
import java.io.IOException;
import java.sql.SQLException;

public final class DashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            request.setAttribute("volunteers", new VolunteerDao().findAll());
            request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
        } catch (SQLException exception) {
            getServletContext().log("Volunteer listing failed; SQL state " + exception.getSQLState());
            response.setStatus(503);
            request.getRequestDispatcher("/WEB-INF/views/admin/unavailable.jsp").forward(request, response);
        }
    }
}
