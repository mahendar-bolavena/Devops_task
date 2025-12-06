#!/bin/bash
set -euo pipefail
env=${1:-dev}
echo "Deploying to ${env}"
# Example: build and push image, then helm upgrade
docker build -t myacr.azurecr.io/backend:latest .
docker push myacr.azurecr.io/backend:latest
helm upgrade --install shopsmart charts/shopsmart -f charts/shopsmart/values.yaml
