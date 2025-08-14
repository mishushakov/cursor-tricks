#!/bin/bash

# E2B Desktop Sandbox Setup Script
#
# This script contains the commands to create a computer use sandbox on E2B.
# Converted from payload.dockerfile

set -e  # Exit on any error

# Environment variables
export DEBIAN_FRONTEND=noninteractive
export DEBIAN_PRIORITY=high
export PIP_DEFAULT_TIMEOUT=100
export PIP_DISABLE_PIP_VERSION_CHECK=1
export PIP_NO_CACHE_DIR=1

echo "Setting up E2B Desktop Sandbox..."

# Desktop environment setup
echo "Installing desktop environment..."
yes | unminimize
apt-get update

# X window server
echo "Installing X window server..."
apt-get install -y xserver-xorg xorg x11-xserver-utils xvfb x11-utils xauth

# XFCE desktop environment
echo "Installing XFCE desktop environment..."
apt-get install -y xfce4 xfce4-goodies

# Basic system utilities
echo "Installing basic system utilities..."
apt-get install -y util-linux sudo curl git wget

# Pip for Python packages
echo "Installing Python pip..."
apt-get install -y python3-pip

# Tools used by the desktop SDK
echo "Installing desktop SDK tools..."
apt-get install -y xdotool scrot ffmpeg

# Streaming server setup
echo "Setting up streaming server..."

# VNC
echo "Installing VNC..."
apt-get install -y x11vnc

# NoVNC
echo "Installing NoVNC..."
git clone --branch e2b-desktop https://github.com/e2b-dev/noVNC.git /opt/noVNC
ln -s /opt/noVNC/vnc.html /opt/noVNC/index.html

# Websockify
echo "Installing websockify..."
apt-get install -y net-tools netcat
pip install numpy
git clone --branch v0.12.0 https://github.com/novnc/websockify /opt/noVNC/utils/websockify

# ~ Make your changes to this template BELOW this line ~

# Install basic applications
echo "Installing basic applications..."
apt-get install -y \
    firefox-esr \
    gedit \
    pcmanfm

echo "E2B Desktop Sandbox setup complete!"
