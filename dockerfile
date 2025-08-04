# Docker image build file
# Purpose: Define Docker image build rules and runtime environment
# Features: Create non-root user, set up standardized directories

# Base image selection
# Based on Python 3.12 slim version, smaller size suitable for production environment
# bookworm is the codename for Debian, providing a stable system environment
FROM python:3.12-slim-bookworm

# Set working directory
# All subsequent operations are performed in the /app directory, maintaining consistency of paths within the container
WORKDIR /app

# Install system dependencies
# Install system tools required by the project: git(version control), wget(download), curl(network requests), unzip(extract)
# Use && to connect commands to reduce image layers, finally clean apt cache to reduce image size
RUN apt-get update && apt-get install -y \
    git \
    wget \
    curl \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Copy Python dependency files
# Copy requirements.txt first, utilizing Docker's caching mechanism
# If requirements.txt hasn't changed, subsequent pip install steps will use cache
COPY requirements.txt .

# Install Python dependency packages
# --no-cache-dir avoids caching, reduces image size
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
# Copy your application code into the container
# It's recommended to use .dockerignore file to exclude unnecessary files, reducing image size
COPY your-app/ ./your-app/
COPY models/ ./models/
COPY inference/ ./inference/

# Set environment variables
# PYTHONPATH: Set Python module search path
# Data directories: Configure standardized data input/output directories
ENV PYTHONPATH=/app
ENV DATA_DIR=/app/data
ENV OUTPUT_DIR=/app/output
ENV MODEL_DIR=/app/models
ENV INFERENCE_DIR=/app/inference

# Create necessary directories
# /input: Standardized input directory for receiving external data
# /output: Standardized output directory for outputting processing results
# Application-related directories: Standard directory structure required by the application
RUN mkdir -p /input /output /app/data /app/models /app/inference

# Security configuration: Create non-root user
# Create appuser group and user to improve container security
# Avoid running applications with root privileges to reduce security risks
RUN groupadd -r appuser && useradd -r -g appuser appuser

# Set file permissions
# Transfer ownership of application directories to appuser
# Ensure the application has permission to access necessary directories
RUN chown -R appuser:appuser /app /input /output

# Switch to non-root user
# Run as appuser after container starts to improve security
USER appuser

# Set container startup command
# ENTRYPOINT: Command executed when container starts, cannot be overridden
# Use array format to avoid shell parsing issues and improve security
ENTRYPOINT ["python", "inference/predict.py"]
