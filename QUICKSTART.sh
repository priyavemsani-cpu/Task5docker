#!/bin/bash
# QUICK START - Student Management System with Docker

echo "=========================================="
echo "  STUDENT MANAGEMENT SYSTEM - QUICK START"
echo "=========================================="
echo ""

# Step 1: Check if Docker is installed
echo "Step 1: Checking Docker installation..."
if command -v docker &> /dev/null; then
    echo "✅ Docker is installed"
    docker --version
else
    echo "❌ Docker not found. Please install Docker first."
    exit 1
fi

echo ""
echo "=========================================="
echo "  BUILD THE IMAGE"
echo "=========================================="
echo ""
echo "Command to run:"
echo "  docker build -t student-management-system ."
echo ""

# Step 2: Build image
read -p "Build image now? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Building image..."
    docker build -t student-management-system .
    echo "✅ Image built successfully!"
else
    echo "Skipped image build"
fi

echo ""
echo "=========================================="
echo "  RUN THE CONTAINER"
echo "=========================================="
echo ""
echo "Command to run:"
echo "  docker run -it -v \$(pwd):/app student-management-system"
echo ""

# Step 3: Run container
read -p "Run container now? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Starting container..."
    docker run -it -v $(pwd):/app student-management-system
else
    echo "Skipped container execution"
    echo ""
    echo "To run later, use:"
    echo "  docker run -it -v \$(pwd):/app student-management-system"
fi

echo ""
echo "=========================================="
echo "  USEFUL DOCKER COMMANDS"
echo "=========================================="
echo ""
echo "List images:"
echo "  docker images | grep student"
echo ""
echo "List running containers:"
echo "  docker ps"
echo ""
echo "View saved data:"
echo "  cat students.json"
echo ""
echo "Remove container:"
echo "  docker rm <container_id>"
echo ""
echo "Remove image:"
echo "  docker rmi student-management-system"
echo ""
echo "=========================================="
echo "  DOCUMENTATION FILES"
echo "=========================================="
echo ""
echo "README.md              - Full documentation with examples"
echo "PROJECT_SUMMARY.md     - Project overview and structure"
echo "VISUAL_SUMMARY.txt     - Visual guide and checklist"
echo "DEMO_OUTPUT.txt        - Example interactions"
echo "DOCKER_COMMANDS.sh     - Docker command reference"
echo ""
