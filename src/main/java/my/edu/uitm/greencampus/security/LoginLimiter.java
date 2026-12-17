package my.edu.uitm.greencampus.security;

import java.time.Clock;
import java.util.HashMap;
import java.util.Map;

public final class LoginLimiter {
    private static final long WINDOW_MS = 15 * 60 * 1000;
    private final Map<String, Attempt> attempts = new HashMap<>();
    private final Clock clock;

    public LoginLimiter() {
        this(Clock.systemUTC());
    }

    public LoginLimiter(Clock clock) {
        this.clock = clock;
    }

    public synchronized boolean allow(String address) {
        long now = clock.millis();
        attempts.entrySet().removeIf(entry -> now - entry.getValue().started >= WINDOW_MS);
        Attempt attempt = attempts.get(address);
        if (attempt == null) {
            if (attempts.size() >= 10000) return false;
            attempt = new Attempt(now);
            attempts.put(address, attempt);
        }
        if (attempt.count >= 10) return false;
        attempt.count++;
        return true;
    }

    public synchronized void clear(String address) {
        attempts.remove(address);
    }

    private static final class Attempt {
        private final long started;
        private int count;

        private Attempt(long started) {
            this.started = started;
        }
    }
}
