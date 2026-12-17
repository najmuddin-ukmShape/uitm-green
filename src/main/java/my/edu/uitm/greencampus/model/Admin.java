package my.edu.uitm.greencampus.model;

public record Admin(long id, String username, String passwordHash, boolean active) {
}
