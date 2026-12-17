package my.edu.uitm.greencampus.web;

import org.junit.Test;
import static org.junit.Assert.*;

public class HtmlTest {
    @Test
    public void escapesStoredNamesAndAttributesWithoutDoubleInterpretation() {
        assertEquals("&lt;script&gt;&amp;&quot;&#39;", Html.escape("<script>&\"'"));
        assertEquals("", Html.escape(null));
    }
}
