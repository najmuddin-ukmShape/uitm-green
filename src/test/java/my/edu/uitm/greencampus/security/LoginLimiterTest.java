package my.edu.uitm.greencampus.security;

import org.junit.Test;
import java.time.Clock;
import static org.junit.Assert.*;

public class LoginLimiterTest {
    @Test
    public void capsAttemptsPerAddressAndClearsAfterSuccessfulLogin() {
        LoginLimiter limiter = new LoginLimiter(Clock.systemUTC());
        for (int i = 0; i < 10; i++) assertTrue(limiter.allow("test-address"));
        assertFalse(limiter.allow("test-address"));
        assertTrue(limiter.allow("another-address"));
        limiter.clear("test-address");
        assertTrue(limiter.allow("test-address"));
    }
}
