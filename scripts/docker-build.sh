#!/bin/bash

set -e

echo "🐳 Building CoolPi Docker image..."

# Check if we're in the right directory
if [ ! -f "Dockerfile" ]; then
    echo "❌ Error: Please run this script from the project root directory"
    exit 1
fi

# Build Docker image
echo "📦 Building Docker image..."
docker build -t coolpi:latest .

echo "✅ Docker image built successfully!"

echo ""
echo "🚀 To run with Docker:"
echo "   docker run --privileged -p 8080:8080 coolpi:latest"
echo ""
echo "🐙 To run with docker-compose:"
echo "   docker-compose up -d"

# Show image size
echo ""
echo "📊 Image details:"
docker images coolpi:latest