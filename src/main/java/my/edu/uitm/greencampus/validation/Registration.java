package my.edu.uitm.greencampus.validation;

import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

public record Registration(String studentId, String fullName, String programCode,
                           String email, String phone, String shirtSize) {
    private static final Set<String> SIZES = Set.of("XS", "S", "M", "L", "XL", "2XL", "3XL");

    public Registration {
        studentId = clean(studentId);
        fullName = clean(fullName);
        programCode = clean(programCode).toUpperCase(Locale.ROOT);
        email = clean(email).toLowerCase(Locale.ROOT);
        phone = clean(phone);
        shirtSize = clean(shirtSize);
    }

    public Map<String, String> errors() {
        Map<String, String> errors = new LinkedHashMap<>();
        if (!studentId.matches("[0-9]{10}")) {
            errors.put("studentId", "Enter your 10-digit UiTM student ID.");
        }
        if (fullName.isBlank() || fullName.length() > 100 || fullName.chars().anyMatch(Character::isISOControl)) {
            errors.put("fullName", "Enter your full name using 1-100 characters.");
        }
        if (!programCode.matches("[A-Z]{2,5}[0-9]{3,4}")) {
            errors.put("programCode", "Enter a program code such as CS230.");
        }
        String local = email.contains("@") ? email.substring(0, email.indexOf('@')) : "";
        if (email.length() > 254 || local.length() > 64 || local.startsWith(".")
                || local.endsWith(".") || local.contains("..")
                || !email.matches("[a-z0-9.!#$%&'*+/=?^_`{|}~-]+@student\\.uitm\\.edu\\.my")) {
            errors.put("email", "Use a valid @student.uitm.edu.my email address.");
        }
        if (phone.length() > 30 || !phone.matches("\\+?[0-9](?:[ -]?[0-9]){8,14}")) {
            errors.put("phone", "Enter 9-15 digits with optional spaces, hyphens or a leading +.");
        }
        if (!SIZES.contains(shirtSize)) {
            errors.put("shirtSize", "Select a T-shirt size from the list.");
        }
        return errors;
    }

    private static String clean(String value) {
        return value == null ? "" : value.strip();
    }
}
