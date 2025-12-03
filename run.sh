#!/bin/bash

# Stop and remove existing container if it exists
echo "Cleaning up existing container..."
docker stop nestjs-sqlite-app 2>/dev/null
docker rm nestjs-sqlite-app 2>/dev/null

# Create volume if it doesn't exist
echo "Creating volume sqlite-data..."
docker volume create sqlite-data

# Build the image
echo "Building Docker image..."
docker build -t nestjs-sqlite-app .

# Run the container
echo "Starting container..."
docker run --name nestjs-sqlite-app \
  -v sqlite-data:/sql-directory \
  -p 3000:3000 \
  nestjs-sqlite-app
