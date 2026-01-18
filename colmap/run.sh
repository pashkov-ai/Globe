#!/bin/bash

# Ensure scripts are executable
chmod +x scripts/*.sh

# 1. Download data
#./scripts/download_data.sh

# 2. Run the docker container
echo "Running COLMAP in Docker..."
docker compose up
