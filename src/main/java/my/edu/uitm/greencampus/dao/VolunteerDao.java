package my.edu.uitm.greencampus.dao;

import my.edu.uitm.greencampus.config.DatabaseConnection;
import my.edu.uitm.greencampus.model.Volunteer;
import my.edu.uitm.greencampus.validation.Registration;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public final class VolunteerDao {
    public void insert(Registration registration) throws SQLException {
        String sql = "INSERT INTO volunteers "
                + "(student_id, full_name, program_code, email, contact_number, tshirt_size) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, registration.studentId());
            statement.setString(2, registration.fullName());
            statement.setString(3, registration.programCode());
            statement.setString(4, registration.email());
            statement.setString(5, registration.phone());
            statement.setString(6, registration.shirtSize());
            statement.executeUpdate();
        }
    }

    public List<Volunteer> findAll() throws SQLException {
        List<Volunteer> volunteers = new ArrayList<>();
        String sql = "SELECT id, student_id, full_name, program_code, email, contact_number, tshirt_size, "
                + "registered_at FROM volunteers ORDER BY registered_at DESC, id DESC";
        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet rows = statement.executeQuery()) {
            while (rows.next()) {
                volunteers.add(new Volunteer(rows.getLong("id"), rows.getString("student_id"),
                        rows.getString("full_name"), rows.getString("program_code"), rows.getString("email"),
                        rows.getString("contact_number"), rows.getString("tshirt_size"),
                        rows.getTimestamp("registered_at").toInstant()));
            }
        }
        return volunteers;
    }
}
