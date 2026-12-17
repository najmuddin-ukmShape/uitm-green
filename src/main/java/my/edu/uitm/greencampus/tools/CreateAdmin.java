package my.edu.uitm.greencampus.tools;

import my.edu.uitm.greencampus.dao.AdminDao;
import my.edu.uitm.greencampus.security.Passwords;
import java.io.Console;
import java.util.Arrays;

public final class CreateAdmin {
    private CreateAdmin() {
    }

    public static void main(String[] args) throws Exception {
        Console console = System.console();
        String username = System.getenv("ADMIN_USERNAME");
        String password = System.getenv("ADMIN_PASSWORD");
        if (username == null && console != null) username = console.readLine("Admin username: ");
        if (password == null && console != null) {
            char[] input = console.readPassword("Admin password (12+ characters): ");
            if (input != null) {
                password = new String(input);
                Arrays.fill(input, '\0');
            }
        }
        if (username == null || !username.matches("[A-Za-z0-9._-]{3,100}")) {
            throw new IllegalArgumentException("Use a username with 3-100 letters, digits, dots, underscores or hyphens.");
        }
        new AdminDao().create(username, Passwords.hash(password));
        System.out.println("Administrator created: " + username);
    }
}
