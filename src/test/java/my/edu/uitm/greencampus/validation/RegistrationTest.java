package my.edu.uitm.greencampus.validation;

import org.junit.Test;
import java.util.Set;
import static org.junit.Assert.*;

public class RegistrationTest {
    @Test
    public void normalizesFieldsWithoutLosingLeadingZeroOrNameCharacters() {
        Registration value = new Registration(" 0123456789 ", " O'Neil \u674e ", " cs230 ",
                " Person@STUDENT.UITM.EDU.MY ", " +60 12-345 6789 ", "2XL");
        assertTrue(value.errors().isEmpty());
        assertEquals("0123456789", value.studentId());
        assertEquals("O'Neil \u674e", value.fullName());
        assertEquals("CS230", value.programCode());
        assertEquals("person@student.uitm.edu.my", value.email());
    }

    @Test
    public void missingFieldsCannotBypassBrowserValidation() {
        assertEquals(Set.of("studentId", "fullName", "programCode", "email", "phone", "shirtSize"),
                new Registration(null, "  ", null, null, null, null).errors().keySet());
    }

    @Test
    public void rejectsMalformedFieldsAndOversizedInput() {
        Registration value = new Registration("12345678901", "x".repeat(101), "CS230<script>",
                "person@student.uitm.edu.my.attacker.test", "0--------", "4XL");
        assertEquals(6, value.errors().size());
        for (String email : new String[]{"a@@student.uitm.edu.my", ".a@student.uitm.edu.my",
                "a..b@student.uitm.edu.my", "a.@student.uitm.edu.my", "a b@student.uitm.edu.my",
                "x".repeat(65) + "@student.uitm.edu.my"}) {
            assertTrue(new Registration("0123456789", "Test", "CS230", email, "0123456789", "M")
                    .errors().containsKey("email"));
        }
    }

    @Test
    public void rejectsControlsAndMalformedPhoneFormatting() {
        for (String phone : new String[]{"12345678", "1234567890123456", "012--3456789", "012\t3456789"}) {
            assertTrue(new Registration("0123456789", "Test", "CS230", "a@student.uitm.edu.my", phone, "M")
                    .errors().containsKey("phone"));
        }
        assertTrue(new Registration("0123456789", "Test\nName", "CS230", "a@student.uitm.edu.my", "0123456789", "M")
                .errors().containsKey("fullName"));
    }
}
