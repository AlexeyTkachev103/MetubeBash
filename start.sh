#!/bin/bash
CONTAINER_NAME="metube"
IMAGE="ghcr.io/alexta69/metube"

sudo docker stop "$CONTAINER_NAME" 2>/dev/null
sudo docker rm "$CONTAINER_NAME" 2>/dev/null
sudo docker pull "$IMAGE"
sudo docker run -d --name "$CONTAINER_NAME" --dns 1.1.1.1 -p 8081:8081 -v ~/Downloads/metube:/downloads "$IMAGE"
