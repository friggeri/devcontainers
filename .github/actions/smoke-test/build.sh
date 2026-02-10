#!/bin/bash
set -e

TEMPLATE=$1
TEMPLATE_DIR="src/${TEMPLATE}"

echo "Building template: ${TEMPLATE}"

# Copy template to temp directory
TEMP_DIR=$(mktemp -d)
cp -r "${TEMPLATE_DIR}/.devcontainer" "${TEMP_DIR}/"

# Build the devcontainer
cd "${TEMP_DIR}"
devcontainer up --workspace-folder .

echo "✓ Template built successfully"
