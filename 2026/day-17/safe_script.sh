#!/bin/bash

set -e

mkdir -p /tmp/devops-test || { echo "Failed to create directory"; exit 1; }

cd /tmp/devops-test || { echo "Failed to enter directory"; exit 1; }

touch test.txt || { echo "Failed to create file"; exit 1; }

echo "Directory and file created successfully"