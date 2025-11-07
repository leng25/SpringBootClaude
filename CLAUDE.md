# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Spring Boot WebFlux application using Gradle with Kotlin DSL for build configuration. The application demonstrates reactive programming with Project Reactor and provides REST endpoints.

**Technology Stack:**
- Spring Boot 3.4.0
- Spring WebFlux (reactive web framework)
- Project Reactor
- Java 21 LTS
- Gradle 9.2.0 (Kotlin DSL)

## Build System

**Build tool:** Gradle (Kotlin DSL)
**Gradle wrapper:** Use `./gradlew` on Linux/Mac or `gradlew.bat` on Windows

### Common Commands

```bash
# Build the project
./gradlew build

# Run the application
./gradlew bootRun

# Run tests
./gradlew test

# Run a single test class
./gradlew test --tests "ClassName"

# Run a single test method
./gradlew test --tests "ClassName.methodName"

# Clean build artifacts
./gradlew clean

# Create executable JAR
./gradlew bootJar
```

## Running the Application

The application starts on port 8080 by default (configured in application.yml).

**Available endpoints:**
- `GET /api/hello?name=YourName` - Returns a greeting message (name parameter is optional, defaults to "World")
- `GET /api/status` - Returns application status as JSON

**Example requests:**
```bash
curl http://localhost:8080/api/hello
curl http://localhost:8080/api/hello?name=Claude
curl http://localhost:8080/api/status
```

## Testing the API

### Using the Test Script

A convenient test script is available to test all endpoints:

```bash
# Make sure the application is running first
./gradlew bootRun

# In another terminal, run the test script
./test-api.sh
```

The `test-api.sh` script tests all available endpoints and displays formatted output.

### Alternative Testing Methods

- **api-requests.http** - HTTP request file for IntelliJ IDEA Ultimate or VS Code REST Client extension
- **curl** - Command-line tool for making HTTP requests (see example requests above)
- **HTTPie** - User-friendly curl alternative (`sudo apt install httpie`)
- **Bruno/Postman** - GUI tools for API testing

### Troubleshooting

If port 8080 is already in use:
```bash
# Find the process using port 8080
lsof -i :8080

# Kill the process (replace PID with the actual process ID)
kill <PID>
```

## Project Structure

```
src/
├── main/
│   ├── java/org/example/
│   │   ├── Main.java              # Spring Boot application entry point
│   │   └── HelloController.java   # REST controller with example endpoints
│   └── resources/
│       └── application.yml         # Application configuration
└── test/
    ├── java/                       # Test code
    └── resources/                  # Test resources
```

## Dependencies

- **Spring Boot Starter WebFlux:** Reactive web framework
- **Spring Boot Starter Test:** Testing support including JUnit 5
- **Reactor Test:** Testing utilities for reactive streams

## Architecture Notes

This is a reactive Spring Boot application using WebFlux. Key architectural points:

- **Reactive Programming:** Controllers return `Mono<T>` types from Project Reactor for non-blocking asynchronous operations
- **REST Controllers:** Annotated with `@RestController` and use standard Spring Web annotations (`@GetMapping`, `@RequestParam`, etc.)
- **Component Scanning:** The `@SpringBootApplication` annotation on Main.java enables component scanning for the `org.example` package
- **Configuration:** Application properties are defined in `application.yml` (server port, logging levels, etc.)
