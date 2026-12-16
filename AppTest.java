package com.demo;

import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.Test;

class AppTest {
    @Test
    void messageHasProjectName() {
        assertTrue(App.message().contains("DevOps Demo"));
    }
}
