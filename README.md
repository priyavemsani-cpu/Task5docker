# Student Management System - Dockerized

A simple Python application for managing student records, containerized using Docker.

## Features

- ✅ Add new students
- ✅ View all students
- ✅ Search for students by roll number
- ✅ Delete student records
- ✅ Persistent data storage (JSON file)

## Project Structure

```
.
├── app.py              # Main Python application
├── requirements.txt    # Python dependencies
├── Dockerfile          # Docker configuration
├── .dockerignore       # Docker ignore file
└── README.md           # This file
```

## Prerequisites

- Docker installed on your system
- For local development (optional): Python 3.11+

## Quick Start

### 1. Build the Docker Image

```bash
docker build -t student-management-system .
```

This command:
- Reads the Dockerfile
- Downloads Python 3.11-slim base image
- Installs dependencies
- Creates a Docker image named `student-management-system`

### 2. Run the Docker Container

```bash
docker run -it -v $(pwd):/app student-management-system
```

Flags explanation:
- `-i` : Keep STDIN open even if not attached (interactive)
- `-t` : Allocate a pseudo-terminal
- `-v $(pwd):/app` : Mount current directory to /app in container (for persistent data)

**Note:** On Windows (PowerShell):
```bash
docker run -it -v ${PWD}:/app student-management-system
```

### 3. Use the Application

Once inside the container, you'll see a menu:

```
========================================
   Student Management System
========================================
1. Add Student
2. View All Students
3. Search Student
4. Delete Student
5. Exit
========================================
```

#### Example Usage:

**Adding a Student:**
```
Enter your choice (1-5): 1
Enter Roll Number: 001
Enter Student Name: John Doe
Enter Grade (A/B/C/D/F): A
✅ Student John Doe added successfully!
```

**Viewing Students:**
```
Enter your choice (1-5): 2
--- Student List ---
Roll No      Name                 Grade   
----------------------------------------
001          John Doe             A       
002          Jane Smith           B       
```

**Searching for a Student:**
```
Enter your choice (1-5): 3
Enter Roll Number to search: 001
✅ Found Student:
  Roll No: 001
  Name: John Doe
  Grade: A
```

**Deleting a Student:**
```
Enter your choice (1-5): 4
Enter Roll Number to delete: 001
✅ Student John Doe deleted successfully!
```

**Exit:**
```
Enter your choice (1-5): 5
👋 Thank you for using Student Management System!
```

## Data Persistence

The application stores student data in `students.json` file. Since we mounted the current directory with `-v $(pwd):/app`, this file will persist on your host machine.

### View saved data:
```bash
cat students.json
```

### Example students.json:
```json
[
  {
    "roll_no": "001",
    "name": "John Doe",
    "grade": "A"
  },
  {
    "roll_no": "002",
    "name": "Jane Smith",
    "grade": "B"
  }
]
```

## Advanced Docker Commands

### View Images
```bash
docker images
```

### View Running Containers
```bash
docker ps
```

### View All Containers (including stopped)
```bash
docker ps -a
```

### Remove Image
```bash
docker rmi student-management-system
```

### Remove Container
```bash
docker rm <container_id>
```

### View Logs
```bash
docker logs <container_id>
```

## Local Development (Without Docker)

If you want to run the application locally:

```bash
# Install dependencies (if any)
pip install -r requirements.txt

# Run the application
python app.py
```

## Dockerfile Explanation

```dockerfile
FROM python:3.11-slim
# Start from lightweight Python image

WORKDIR /app
# Set working directory inside container

COPY requirements.txt .
# Copy dependencies file

RUN pip install --no-cache-dir -r requirements.txt
# Install Python dependencies

COPY app.py .
# Copy application code

CMD ["python", "app.py"]
# Default command to run
```

## Troubleshooting

### "Permission denied" when running docker commands
- Add your user to docker group: `sudo usermod -aG docker $USER`
- Or prefix commands with `sudo`

### "Cannot create container" error
- Make sure the image was built: `docker build -t student-management-system .`
- Check if port is already in use

### Container exits immediately
- Run with `-it` flags to keep it interactive
- Check logs: `docker logs <container_id>`

## Summary

1. ✅ **Python Application Created**: Student Management System with CRUD operations
2. ✅ **Dockerfile Created**: Containerizes the Python application
3. ✅ **Image Built**: Use `docker build` command
4. ✅ **Container Running**: Use `docker run -it -v $(pwd):/app student-management-system`
5. ✅ **Data Persistent**: JSON file stored on host machine
6. ✅ **Interactive**: Application runs inside container with full functionality

Enjoy managing students from within Docker! 🐳
