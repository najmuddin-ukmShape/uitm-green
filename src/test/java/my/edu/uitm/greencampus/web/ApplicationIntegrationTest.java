package my.edu.uitm.greencampus.web;

import my.edu.uitm.greencampus.config.DatabaseConnection;
import my.edu.uitm.greencampus.dao.AdminDao;
import my.edu.uitm.greencampus.security.Passwords;
import org.junit.After;
import org.junit.Assume;
import org.junit.Before;
import org.junit.Test;

import java.net.CookieManager;
import java.net.CookiePolicy;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.Duration;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import static org.junit.Assert.*;

public class ApplicationIntegrationTest {
    private HttpClient client;
    private CookieManager cookies;
    private String base;
    private String username;
    private String password;
    private String email;

    @Before
    public void setup() throws Exception {
        Assume.assumeTrue("true".equalsIgnoreCase(System.getenv("APP_INTEGRATION_TEST")));
        base = System.getenv().getOrDefault("APP_BASE_URL", "http://localhost:8080/uitm-green-campus");
        String suffix = UUID.randomUUID().toString();
        username = "http-test-" + suffix;
        password = UUID.randomUUID().toString();
        email = "http-test-" + suffix + "@student.uitm.edu.my";
        new AdminDao().create(username, Passwords.hash(password));
        cookies = new CookieManager(null, CookiePolicy.ACCEPT_ALL);
        client = HttpClient.newBuilder().cookieHandler(cookies).connectTimeout(Duration.ofSeconds(10))
                .followRedirects(HttpClient.Redirect.NEVER).build();
    }

    @After
    public void cleanup() throws Exception {
        if (username == null) return;
        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement volunteer = connection.prepareStatement("DELETE FROM volunteers WHERE email = ?");
             PreparedStatement admin = connection.prepareStatement("DELETE FROM admins WHERE username = ?")) {
            volunteer.setString(1, email);
            volunteer.executeUpdate();
            admin.setString(1, username);
            admin.executeUpdate();
        }
    }

    @Test
    public void registrationLoginDashboardAndLogoutWorkAgainstMySql() throws Exception {
        HttpResponse<String> anonymous = get("/admin/dashboard");
        assertEquals(303, anonymous.statusCode());
        assertTrue(anonymous.headers().allValues("set-cookie").stream().anyMatch(value ->
                value.contains("HttpOnly") && value.contains("SameSite=Lax")));
        HttpResponse<String> home = get("/");
        assertEquals(200, home.statusCode());
        assertEquals("no-store", home.headers().firstValue("cache-control").orElse(""));

        Map<String, String> fields = new LinkedHashMap<>();
        fields.put("studentId", "9" + String.format("%09d", UUID.randomUUID().getLeastSignificantBits() & 0x1fffffffL));
        fields.put("fullName", "HTTP Test O'Neil \u674e");
        fields.put("programCode", "cs230");
        fields.put("email", email);
        fields.put("phone", "+60 12-345 6789");
        fields.put("shirtSize", "M");
        assertEquals(403, post("/register", fields).statusCode());
        fields.put("csrfToken", token(home.body()));
        fields.put("phone", "0--------");
        assertEquals(400, post("/register", fields).statusCode());
        fields.put("phone", "+60 12-345 6789");
        HttpResponse<String> saved = post("/register", fields);
        assertEquals(201, saved.statusCode());
        assertTrue(saved.body().contains("Registration successful"));
        assertEquals(409, post("/register", fields).statusCode());

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement("SELECT program_code, registered_at FROM volunteers WHERE email = ?")) {
            statement.setString(1, email);
            try (ResultSet rows = statement.executeQuery()) {
                assertTrue(rows.next());
                assertEquals("CS230", rows.getString(1));
                assertNotNull(rows.getTimestamp(2));
                assertFalse(rows.next());
            }
        }

        HttpResponse<String> login = get("/login");
        String sessionBefore = sessionId();
        assertEquals(403, post("/login", Map.of("username", username, "password", password)).statusCode());
        assertEquals(401, post("/login", Map.of("username", username, "password", "wrong-password",
                "csrfToken", token(login.body()))).statusCode());
        assertEquals(303, post("/login", Map.of("username", username, "password", password,
                "csrfToken", token(login.body()))).statusCode());
        assertNotEquals(sessionBefore, sessionId());
        HttpResponse<String> dashboard = get("/admin/dashboard");
        assertEquals(200, dashboard.statusCode());
        assertTrue(dashboard.body().contains(email));
        assertTrue(dashboard.body().contains("HTTP Test O&#39;Neil \u674e"));
        assertEquals(404, get("/WEB-INF/views/admin/dashboard.jsp").statusCode());
        assertEquals(405, get("/logout").statusCode());
        assertEquals(403, post("/logout", Map.of()).statusCode());
        assertEquals(303, post("/logout", Map.of("csrfToken", token(dashboard.body()))).statusCode());
        assertEquals(303, get("/admin/dashboard").statusCode());
        assertEquals(403, post("/register", fields).statusCode());
    }

    @Test
    public void disablingAccountRevokesDashboardAccess() throws Exception {
        String csrf = token(get("/login").body());
        assertEquals(303, post("/login", Map.of("username", username, "password", password, "csrfToken", csrf)).statusCode());
        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement("UPDATE admins SET is_active = FALSE WHERE username = ?")) {
            statement.setString(1, username);
            assertEquals(1, statement.executeUpdate());
        }
        assertEquals(303, get("/admin/dashboard").statusCode());
        csrf = token(get("/login").body());
        assertEquals(401, post("/login", Map.of("username", username, "password", password, "csrfToken", csrf)).statusCode());
    }

    private HttpResponse<String> get(String path) throws Exception {
        return client.send(HttpRequest.newBuilder(URI.create(base + path)).timeout(Duration.ofSeconds(20)).GET().build(),
                HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
    }

    private HttpResponse<String> post(String path, Map<String, String> fields) throws Exception {
        String body = fields.entrySet().stream().map(entry -> URLEncoder.encode(entry.getKey(), StandardCharsets.UTF_8)
                + "=" + URLEncoder.encode(entry.getValue(), StandardCharsets.UTF_8)).collect(Collectors.joining("&"));
        return client.send(HttpRequest.newBuilder(URI.create(base + path)).timeout(Duration.ofSeconds(20))
                .header("Content-Type", "application/x-www-form-urlencoded")
                .POST(HttpRequest.BodyPublishers.ofString(body)).build(), HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
    }

    private String sessionId() {
        return cookies.getCookieStore().getCookies().stream().filter(cookie -> "JSESSIONID".equals(cookie.getName()))
                .findFirst().orElseThrow().getValue();
    }

    private String token(String html) {
        Matcher matcher = Pattern.compile("name=\"csrfToken\" value=\"([^\"]+)\"").matcher(html);
        assertTrue("Expected a CSRF token in rendered page", matcher.find());
        return matcher.group(1);
    }
}
