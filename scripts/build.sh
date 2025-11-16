#!/bin/bash

# Use podman if docker is not available
if command -v docker >/dev/null 2>&1; then
    DOCKER_CMD=docker
elif command -v podman >/dev/null 2>&1; then
    DOCKER_CMD=podman
else
    echo "Error: Neither docker nor podman found. Please install one of them."
    exit 1
fi

$DOCKER_CMD build -t dotfiles:latest .