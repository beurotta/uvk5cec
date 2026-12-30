#!/bin/sh
set -e

CONTAINER_NAME="uvk5-build-$$"
trap 'docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true' EXIT

docker build -t uvk5 .
docker run --name "$CONTAINER_NAME" uvk5 /bin/bash -c "cd /app && make"

mkdir -p "${PWD}/compiled-firmware"
docker cp "${CONTAINER_NAME}:/app/firmware.packed.bin" "${PWD}/compiled-firmware/"
docker cp "${CONTAINER_NAME}:/app/firmware.bin" "${PWD}/compiled-firmware/"

