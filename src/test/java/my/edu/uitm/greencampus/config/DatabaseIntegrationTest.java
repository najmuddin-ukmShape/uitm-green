package my.edu.uitm.greencampus.config;

import org.junit.After;
import org.junit.Assume;
import org.junit.Before;
import org.junit.Test;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.UUID;

import static org.junit.Assert.*;

public class DatabaseIntegrationTest {
    private Connection connection;
    private String studentId;
    private String email;

    @Before
    public void connect() throws SQLException {
        Assume.assumeTrue("true".equalsIgnoreCase(System.getenv("DB_INTEGRATION_TEST")));
        connection = DatabaseConnection.getConnection();
        connection.setAutoCommit(false);
        studentId = "0" + String.format("%09d", UUID.randomUUID().getLeastSignificantBits() & 0x1fffffffL);
        email = "schema-test-" + UUID.randomUUID() + "@student.uitm.edu.my";
    }

    @After
    public void rollback() throws SQLException {
        if (connection != null) {
            try {
                connection.rollback();
            } finally {
                connection.close();
            }
        }
    }

    @Test
    public void savesAllFieldsAndGeneratesTimestamp() throws SQLException {
        long id = insertVolunteer(studentId, email, "2XL", "Schema O'Neil \u674e");
        try (PreparedStatement statement = connection.prepareStatement("SELECT * FROM volunteers WHERE id = ?")) {
            statement.setLong(1, id);
            try (ResultSet rows = statement.executeQuery()) {
                assertTrue(rows.next());
                assertEquals(studentId, rows.getString("student_id"));
                assertEquals("Schema O'Neil \u674e", rows.getString("full_name"));
                assertEquals("CS230", rows.getString("program_code"));
                assertEquals(email, rows.getString("email"));
                assertEquals("+60 12-345 6789", rows.getString("contact_number"));
                assertEquals("2XL", rows.getString("tshirt_size"));
                assertNotNull(rows.getTimestamp("registered_at"));
            }
        }
        try (Statement statement = connection.createStatement();
             ResultSet rows = statement.executeQuery("SELECT TIMESTAMPDIFF(SECOND, UTC_TIMESTAMP(), NOW())")) {
            assertTrue(rows.next());
            assertEquals(0, rows.getInt(1));
        }
    }

    @Test
    public void rejectsDuplicateStudentId() throws SQLException {
        insertVolunteer(studentId, email, "M", "Schema Test");
        SQLException error = assertThrows(SQLException.class,
                () -> insertVolunteer(studentId, "other-" + email, "M", "Schema Test"));
        assertEquals(1062, error.getErrorCode());
    }

    @Test
    public void rejectsDuplicateEmail() throws SQLException {
        insertVolunteer(studentId, email, "M", "Schema Test");
        SQLException error = assertThrows(SQLException.class,
                () -> insertVolunteer("1" + studentId.substring(1), email, "M", "Schema Test"));
        assertEquals(1062, error.getErrorCode());
    }

    @Test
    public void rejectsNullRequiredField() {
        SQLException error = assertThrows(SQLException.class,
                () -> insertVolunteer(studentId, email, "M", null));
        assertEquals(1048, error.getErrorCode());
    }

    @Test
    public void rejectsUnsupportedShirtSize() {
        SQLException error = assertThrows(SQLException.class,
                () -> insertVolunteer(studentId, email, "4XL", "Schema Test"));
        assertEquals(1265, error.getErrorCode());
    }

    @Test
    public void adminDefaultsAndUniqueUsernameWork() throws SQLException {
        String username = "schema-test-" + UUID.randomUUID();
        // No login account is provisioned: this placeholder row is always rolled back.
        String hash = "integration-test-placeholder-not-a-password-hash";
        String sql = "INSERT INTO admins (username, password_hash) VALUES (?, ?)";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, username);
            statement.setString(2, hash);
            assertEquals(1, statement.executeUpdate());
            SQLException error = assertThrows(SQLException.class, statement::executeUpdate);
            assertEquals(1062, error.getErrorCode());
        }
        try (PreparedStatement statement = connection.prepareStatement("SELECT * FROM admins WHERE username = ?")) {
            statement.setString(1, username);
            try (ResultSet rows = statement.executeQuery()) {
                assertTrue(rows.next());
                assertEquals(hash, rows.getString("password_hash"));
                assertTrue(rows.getBoolean("is_active"));
                assertNotNull(rows.getTimestamp("created_at"));
            }
        }
    }

    private long insertVolunteer(String student, String address, String size, String name) throws SQLException {
        String sql = "INSERT INTO volunteers "
                + "(student_id, full_name, program_code, email, contact_number, tshirt_size) "
                + "VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement statement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            statement.setString(1, student);
            statement.setString(2, name);
            statement.setString(3, "CS230");
            statement.setString(4, address);
            statement.setString(5, "+60 12-345 6789");
            statement.setString(6, size);
            assertEquals(1, statement.executeUpdate());
            try (ResultSet keys = statement.getGeneratedKeys()) {
                assertTrue(keys.next());
                return keys.getLong(1);
            }
        }
    }
}
