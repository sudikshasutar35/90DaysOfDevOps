#!/bin/bash

set -euo pipefail

echo "Testing pipefail"

ls /nonexistent_folder | wc -l

echo "This line will not execute."
