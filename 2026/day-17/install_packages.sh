#!/bin/bash

# Check root permission
if [ "$EUID" -ne 0 ]; then
    echo "Run as root"
    exit 1
fi

# Package list
packages=("nginx" "curl" "wget")

# Check and install packages
for package in "${packages[@]}"
do
    if dpkg -s "$package" &> /dev/null; then
        echo "$package is already installed"
    else
        echo "Installing $package..."

        if apt-get install -y "$package"; then
            echo "$package installed successfully"
        else
            echo "Failed to install $package"
        fi
    fi
done

echo "Package installation process completed!"