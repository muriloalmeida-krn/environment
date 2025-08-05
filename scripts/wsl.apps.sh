#!/bin/bash

set -e

echo 'Update and install required packages...'
sudo apt install -y curl wget gnupg

echo 'Updating package lists and upgrading...'
sudo apt update && sudo apt upgrade -y

echo 'Installing Docker...'
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER
