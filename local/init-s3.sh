#!/usr/bin/env bash
set -euo pipefail

BUCKET="aws-k8s-platform-dev-artifacts"
echo "[localstack-init] Creating S3 bucket ${BUCKET} with versioning..."
awslocal s3 mb "s3://${BUCKET}"
awslocal s3api put-bucket-versioning \
  --bucket "${BUCKET}" \
  --versioning-configuration Status=Enabled
echo "[localstack-init] S3 bucket ${BUCKET} ready."
