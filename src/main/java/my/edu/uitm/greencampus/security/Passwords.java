package my.edu.uitm.greencampus.security;

import java.nio.charset.StandardCharsets;
import org.mindrot.jbcrypt.BCrypt;

public final class Passwords {
    private static final String DUMMY_HASH = BCrypt.hashpw("dummy-account-comparison", BCrypt.gensalt(12));

    private Passwords() {
    }

    public static boolean validLength(String password) {
        return password != null && password.getBytes(StandardCharsets.UTF_8).length <= 72;
    }

    public static String hash(String password) {
        if (!validLength(password) || password.length() < 12) {
            throw new IllegalArgumentException("Use a password of at least 12 characters and at most 72 UTF-8 bytes.");
        }
        return BCrypt.hashpw(password, BCrypt.gensalt(12));
    }

    public static boolean verify(String password, String hash) {
        if (password == null || password.isEmpty() || !validLength(password)) return false;
        try {
            boolean matches = BCrypt.checkpw(password, hash == null ? DUMMY_HASH : hash);
            return hash != null && matches;
        } catch (IllegalArgumentException exception) {
            return false;
        }
    }
}
