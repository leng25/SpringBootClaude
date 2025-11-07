#!/bin/bash

# API Testing Script for Spring Boot Application
# Make sure the application is running on port 8080

echo "Testing Spring Boot API endpoints..."
echo ""

echo "1. GET /api/hello (default name)"
echo "Request: GET http://localhost:8080/api/hello"
curl -w "\n\n" http://localhost:8080/api/hello
echo "---"

echo "2. GET /api/hello?name=Claude"
echo "Request: GET http://localhost:8080/api/hello?name=Claude"
curl -w "\n\n" http://localhost:8080/api/hello?name=Claude
echo "---"

echo "3. GET /api/hello?name=John"
echo "Request: GET http://localhost:8080/api/hello?name=John"
curl -w "\n\n" http://localhost:8080/api/hello?name=John
echo "---"

echo "4. GET /api/status"
echo "Request: GET http://localhost:8080/api/status"
curl -w "\n\n" http://localhost:8080/api/status
echo ""
echo "---"

echo ""
echo "All tests completed!"
