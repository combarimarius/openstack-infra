#!/usr/bin/env bash

#crée le bucket s3
set -euo pipefail

BUCKET_NAME="openstack-infra-tfstate-bucket"
AWS_REGION="eu-west-3"

if aws s3api head-bucket --bucket "$BUCKET_NAME" 2>/dev/null; then
    echo "Le bucket '$BUCKET_NAME' existe déjà"
else 
    aws s3api create-bucket --bucket "$BUCKET_NAME" --region "$AWS_REGION" \
        --create-bucket-configuration LocationConstraint="$AWS_REGION"
fi

aws s3api put-bucket-versioning --bucket "$BUCKET_NAME" \
    --versioning-configuration Status=Enabled

echo "Le bucket a été créé avec succès ($BUCKET_NAME)" 