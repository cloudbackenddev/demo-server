package com.example.demo;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import java.security.Principal;

@RestController
public class ProviderController {

    @GetMapping("/secure-data")
    public String getSecureData(Principal principal) {
        // principal.getName() will show the CN of the client certificate (e.g., outbound-client)
        return "Mutual TLS Success! Hello, ";
    }
}
