#!/bin/bash
# Quick reference guide for Docker commands

echo "=========================================="
echo "  STUDENT MANAGEMENT SYSTEM - DOCKER"
echo "=========================================="
echo ""

echo "STEP 1: Build Docker Image"
echo "Command: docker build -t student-management-system ."
echo ""

echo "STEP 2: Run Docker Container (Interactive)"
echo "Command: docker run -it -v \$(pwd):/app student-management-system"
echo ""

echo "STEP 3: View All Docker Images"
echo "Command: docker images"
echo ""

echo "STEP 4: View Running Containers"
echo "Command: docker ps"
echo ""

echo "STEP 5: Clean Up"
echo "Command: docker rm <container_id>"
echo "Command: docker rmi student-management-system"
echo ""

echo "=========================================="
echo "  QUICK START COMMANDS"
echo "=========================================="
echo ""
echo "Build: docker build -t student-management-system ."
echo "Run:   docker run -it -v \$(pwd):/app student-management-system"
echo ""
