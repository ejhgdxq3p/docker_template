#!/usr/bin/env bash
# Docker image build and export script
# Purpose: Automate Docker image building and export as portable compressed file
# Features: One-click build process, complete error handling, cross-platform deployment support

# Get absolute path of the directory where the script is located
# Ensure the script can execute correctly from any location, unaffected by current working directory
SCRIPTPATH="$( cd "$(dirname "$0")" ; pwd -P )"

# Configure Docker image tag
# Use meaningful tag names for easy identification and management of images
# This tag can be modified according to project requirements
DOCKER_TAG="toothfairy3-multiinstance-algorithm"

# Set output filename
# Use image tag as filename for consistency
# .tar.gz format is convenient for transfer and storage
OUTPUT_FILE="$DOCKER_TAG.tar.gz"

# Output build start information
echo "Building Docker image: $DOCKER_TAG"

# Build Docker image
# -t: Specify image tag
# .: Use Dockerfile in current directory
# Build process will display detailed progress information
docker build -t $DOCKER_TAG .

# Check build result
# $?: Get exit status code of the previous command
# 0 indicates success, non-zero indicates failure
if [ $? -eq 0 ]; then
    # Build successful, output confirmation message
    echo "Docker image built successfully"
    
    # Start exporting image
    echo "Exporting Docker image: $DOCKER_TAG"
    
    # Save Docker image to tar file and compress
    # docker save: Save image as tar format
    # | gzip -c: Compress to gzip format through pipeline
    # > $OUTPUT_FILE: Redirect to output file
    docker save $DOCKER_TAG | gzip -c > $OUTPUT_FILE
    
    # Check export result
    if [ $? -eq 0 ]; then
        # Export successful, display result information
        echo "Docker image saved and compressed to $OUTPUT_FILE"
        echo "Export completed successfully: $OUTPUT_FILE"
    else
        # Export failed, display error message and exit
        echo "Error: Failed to save Docker image"
        exit 1
    fi
else
    # Build failed, display error message and exit
    echo "Error: Failed to build Docker image"
    exit 1
fi 