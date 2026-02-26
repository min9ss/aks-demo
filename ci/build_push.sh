#!/bin/bash
set -e
echo "Building backend image..."
docker build -t myacr.azurecr.io/backend:latest ../../src/backend
docker push myacr.azurecr.io/backend:latest
