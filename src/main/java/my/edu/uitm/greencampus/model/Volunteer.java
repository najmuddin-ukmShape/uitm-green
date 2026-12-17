package my.edu.uitm.greencampus.model;

import java.time.Instant;

public record Volunteer(long id, String studentId, String fullName, String programCode,
                        String email, String phone, String shirtSize, Instant registeredAt) {
}
