package my.edu.uitm.greencampus.web;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import my.edu.uitm.greencampus.dao.VolunteerDao;
import my.edu.uitm.greencampus.security.Csrf;
import my.edu.uitm.greencampus.validation.Registration;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

public final class RegistrationServlet extends HttpServlet {
    private final VolunteerDao volunteers = new VolunteerDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        if (!Csrf.valid(request)) {
            WebSupport.json(response, 403, Map.of("message", "Your form session expired. Reload the page and try again."));
            return;
        }
        Registration registration = new Registration(request.getParameter("studentId"), request.getParameter("fullName"),
                request.getParameter("programCode"), request.getParameter("email"),
                request.getParameter("phone"), request.getParameter("shirtSize"));
        Map<String, String> errors = registration.errors();
        if (!errors.isEmpty()) {
            WebSupport.json(response, 400, Map.of("message", "Please check the highlighted fields.", "errors", errors));
            return;
        }
        try {
            volunteers.insert(registration);
            WebSupport.json(response, 201, Map.of("message", "Registration successful. Thank you for volunteering!"));
        } catch (SQLException exception) {
            if (exception.getErrorCode() == 1062) {
                WebSupport.json(response, 409, Map.of("message", "This student ID or email is already registered."));
            } else {
                getServletContext().log("Registration save failed; SQL state " + exception.getSQLState());
                WebSupport.json(response, 503, Map.of("message", "Registration is temporarily unavailable. Please try again later."));
            }
        }
    }
}
