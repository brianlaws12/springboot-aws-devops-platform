package com.ironcloudops.awsdevopsproject.controllers;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import java.time.Instant;
import java.util.Map;
import org.springframework.http.ResponseEntity;


@RestController
public class MainController {

    public record StatusResponse(String status, Instant timestamp) {}
    public record HealthResponse(String status) {}

    @GetMapping("/")
    public Map<String, Object> appInfo() {
        return Map.of(
                "app", "springboot-aws-devops-app",
                "version", "0"
        );
    }

    @GetMapping("/health")
    public ResponseEntity<HealthResponse> health() {
        return ResponseEntity.ok(new HealthResponse("UP"));
    }

    @GetMapping("/api/status")
    public StatusResponse apiStatus() {
        return new StatusResponse("RUNNING", Instant.now());
    }

    @GetMapping("/api/info")
    public Map<String, Object> apiInfo() {
        return Map.of(
                "app", "springboot-aws-devops-app",
                "version", "0"
        );
    }

}