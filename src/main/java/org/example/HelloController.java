package org.example;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import reactor.core.publisher.Mono;

@RestController
@RequestMapping("/api")
public class HelloController {

    @GetMapping("/hello")
    public Mono<String> hello(@RequestParam(defaultValue = "World") String name) {
        return Mono.just("Hello, " + name + "!");
    }

    @GetMapping("/status")
    public Mono<StatusResponse> status() {
        return Mono.just(new StatusResponse("running", "Spring Boot WebFlux application"));
    }

    record StatusResponse(String status, String message) {}
}
