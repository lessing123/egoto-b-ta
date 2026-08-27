#!/usr/bin/env bash
set -euo pipefail

: "Check env vars"
: "PROJECT_ID, REGION, SERVICE_NAME"
if [ -z "${PROJECT_ID:-}" ] || [ -z "${REGION:-}" ] || [ -z "${SERVICE_NAME:-}" ]; then
  echo "Please set PROJECT_ID, REGION and SERVICE_NAME environment variables." >&2
  exit 2
fi

IMAGE="gcr.io/${PROJECT_ID}/${SERVICE_NAME}:latest"

echo "Building container and pushing to ${IMAGE}"
gcloud builds submit --tag "${IMAGE}"

echo "Deploying to Cloud Run: ${SERVICE_NAME} in ${REGION}"
gcloud run deploy "${SERVICE_NAME}" \
  --image "${IMAGE}" \
  --region "${REGION}" \
  --platform managed \
  --allow-unauthenticated

echo "Deployment complete."
