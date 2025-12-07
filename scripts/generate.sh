#!/bin/bash

# Ensure we are in the repo root
REPO_ROOT=$(pwd)

echo "🚀 Starting SAMS SDK generation..."

# --- PYTHON ---
echo "🐍 Generating Python Client..."
docker run --rm -v "${REPO_ROOT}:/local" openapitools/openapi-generator-cli generate \
    -i /local/specs/sams-api.json \
    -g python \
    -o /local/clients/python/generated \
    --additional-properties=packageName=sams_api_raw,projectName=sams-sdk-python

# --- PHP ---
echo "🐘 Generating PHP Client..."
docker run --rm -v "${REPO_ROOT}:/local" openapitools/openapi-generator-cli generate \
    -i /local/specs/sams-api.json \
    -g php \
    -o /local/clients/php/generated \
    --additional-properties=variableNamingConvention=camelCase,invokerPackage=Sams\\Api,packageName=sams-sdk-php

# --- Node/TypeScript ---
echo "📦 Generating TypeScript/Node Client..."
docker run --rm -v "${REPO_ROOT}:/local" openapitools/openapi-generator-cli generate \
    -i /local/specs/sams-api.json \
    -g typescript-axios \
    -o /local/clients/node/generated \
    --additional-properties=npmName=@sams-sdk/client,npmVersion=0.1.0

echo "✅ Success! All clients have been regenerated."