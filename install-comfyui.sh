#!/bin/bash

ORIGINAL_DIR=$(pwd)
REPO_URL="https://github.com/mmartial/ComfyUI-Nvidia-Docker"
REPO_NAME="ComfyUI-Nvidia-Docker"

# Install Nvidia Container Toolkit
yay -S --noconfirm --needed nvidia-container-toolkit

cd ~

# Check if the repository already exists
if [ -d "$REPO_NAME" ]; then
  echo "Repository '$REPO_NAME' already exists. Skipping clone"
else
  git clone "$REPO_URL"
fi

# Check if the clone was successful
if [ $? -eq 0 ]; then
  cd "$REPO_NAME"
  mkdir run basedir
else
  echo "Failed to clone the repository."
  exit 1
fi

