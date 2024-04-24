#!/bin/bash

# Get the first argument
first_arg=$1

# Get the second argument
second_arg=$2

# Check if the Docker image is already built
if ! docker images | grep -q "engine-switcher"; then
    echo "Docker image not found. Building the Docker image..."
    docker build -t engine-switcher - < Dockerfile
fi

# Get the current directory
CURRENT_DIR=$(pwd)

# Run the Docker container with the current directory mounted
docker run -v $CURRENT_DIR:/tmp engine-switcher  -e $first_arg -f $second_arg