#!/bin/bash
# deploy.sh - builds the image, replaces the old container, runs healthcheck.sh.
# Usage: ./scripts/deploy.sh <version>   example: ./scripts/deploy.sh 1.1
# Exits non-zero if any step fails.

PROJECT_DIR="$HOME/portfolio"
IMAGE="mysite"
NAME="portfolio"
VERSION="$1"

if [ -z "$VERSION" ]; then
    echo "Usage: $0 <version>   example: $0 1.1" >&2
    exit 2
fi

if [ ! -f "$PROJECT_DIR/Dockerfile" ]; then
    echo "Error: Dockerfile not found in $PROJECT_DIR" >&2
    exit 3
fi

cd "$PROJECT_DIR" || { echo "Error: cannot enter $PROJECT_DIR" >&2; exit 3; }

echo "Building $IMAGE:$VERSION ..."
docker build -t "$IMAGE:$VERSION" . || { echo "Error: docker build failed" >&2; exit 4; }

echo "Removing old container (if any) ..."
docker stop "$NAME" >/dev/null 2>&1
docker rm "$NAME" >/dev/null 2>&1

echo "Starting new container ..."
docker run -d --name "$NAME" --restart unless-stopped -p 80:80 "$IMAGE:$VERSION" \
    || { echo "Error: container failed to start" >&2; exit 5; }

sleep 2
"$PROJECT_DIR/scripts/healthcheck.sh" || { echo "Error: health check failed after deploy" >&2; exit 6; }

echo "Deploy successful: $IMAGE:$VERSION"
exit 0
