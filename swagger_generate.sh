#!/bin/bash

# Install swag if not installed
if ! command -v swag &> /dev/null
then
    echo "Installing swag..."
    go install github.com/swaggo/swag/cmd/swag@latest
fi

# Generate swagger documentation
echo "Generating Swagger documentation..."
swag init -g main.go -o ./docs

echo "Swagger documentation generated successfully."
echo "Run your application and visit http://localhost:8080/swagger/index.html to access Swagger UI."