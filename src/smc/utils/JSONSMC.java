package smc.utils;

import com.fasterxml.jackson.core.io.JsonStringEncoder;

/**
 * Escapes text for placement inside a JSON string literal of a hand-built payload.
 */
public final class JSONSMC {
    private JSONSMC() {
    }

    /**
     * Returns the value with quotes, backslashes and control characters (newlines included) escaped as JSON
     * requires, without the surrounding quotes. A {@code null} value becomes an empty string.
     */
    public static String escape(String value) {
        if (value == null) {
            return "";
        }
        return new String(JsonStringEncoder.getInstance().quoteAsString(value));
    }
}
