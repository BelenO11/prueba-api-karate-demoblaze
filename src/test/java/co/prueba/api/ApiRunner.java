package co.prueba.api;

import com.intuit.karate.junit5.Karate;

class ApiRunner {

    @Karate.Test
    Karate testSignup() {
        return Karate.run("signup").relativeTo(getClass());
    }

    @Karate.Test
    Karate testLogin() {
        return Karate.run("login").relativeTo(getClass());
    }

    @Karate.Test
    Karate testAll() {
        return Karate.run().relativeTo(getClass());
    }
}
