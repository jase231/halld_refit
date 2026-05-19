#!/bin/bash

# exit immediately if a command fails
set -e

REPO_URL="https://github.com/jase231/halld_recon.git"
BRANCH_NAME="serwe_standalone_fitter"
TARGET_DIR="src/libraries/KINFITTER"
# -------------------------------

echo "Cloning branch '$BRANCH_NAME' from $REPO_URL..."
git clone -b "$BRANCH_NAME" "$REPO_URL"

echo "Navigating to $CLONE_DIR/$TARGET_DIR..."
cd "halld_recon/$TARGET_DIR"

echo "Running make..."
make

echo "Build complete! Navigate to halld_recon/$TARGET_DIR to access the halld_refit library."