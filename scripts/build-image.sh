#!/bin/bash
set -e

IMAGE_NAME="pyspark-job"
IMAGE_TAG="v0"
K3D_CLUSTER="multiserver"
PLATFORM="linux/arm64"

echo "Building Docker image..."
docker build  --platform ${PLATFORM} -t ${IMAGE_NAME}:${IMAGE_TAG} .

echo "Importing image into k3d cluster..."
k3d image import ${IMAGE_NAME}:${IMAGE_TAG} -c ${K3D_CLUSTER}

echo "Done! Image ${IMAGE_NAME}:${IMAGE_TAG} is ready to use in k3d."