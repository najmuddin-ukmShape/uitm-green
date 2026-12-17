package my.edu.uitm.greencampus.security;

import org.junit.Test;
import static org.junit.Assert.*;

public class PasswordsTest {
    @Test
    public void hashesAndVerifiesWithoutPlaintextStorage() {
        String password = "test-only-correct-password";
        String hash = Passwords.hash(password);
        assertNotEquals(password, hash);
        assertTrue(hash.startsWith("$2a$12$"));
        assertTrue(Passwords.verify(password, hash));
        assertFalse(Passwords.verify("incorrect-password", hash));
        assertFalse(Passwords.verify(password, null));
        assertFalse(Passwords.verify(password, "invalid-hash"));
    }

    @Test
    public void enforcesBcryptByteLimitInsteadOfTruncatingPasswords() {
        assertThrows(IllegalArgumentException.class, () -> Passwords.hash("short"));
        assertThrows(IllegalArgumentException.class, () -> Passwords.hash("x".repeat(73)));
        assertFalse(Passwords.validLength("\u674e".repeat(25)));
        assertTrue(Passwords.validLength("x".repeat(72)));
        assertFalse(Passwords.verify("x".repeat(73), null));
    }
}
