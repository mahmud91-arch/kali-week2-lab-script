#!/bin/bash

# Week 2 Kali Linux Lab Automation Script
# Author: Muhmud
# Date: $(date)

BASE_DIR="/opt/week2-lab-tools"

echo "[+] Creating base directory at $BASE_DIR"
sudo mkdir -p $BASE_DIR

declare -A tools=(
    ["nmap"]="apt"
    ["nikto"]="apt"
    ["gobuster"]="apt"
    ["wpscan"]="apt"
    ["sqlmap"]="git"
    ["hydra"]="apt"
    ["dirb"]="apt"
    ["whatweb"]="apt"
    ["enum4linux"]="git"
    ["seclists"]="apt"
)

echo "[+] Updating package list"
sudo apt update -y

for tool in "${!tools[@]}"; do
    TOOL_DIR="$BASE_DIR/$tool"
    echo "[+] Creating directory: $TOOL_DIR"
    sudo mkdir -p "$TOOL_DIR"

    case "${tools[$tool]}" in
        apt)
            echo "[+] Installing $tool via apt"
            sudo apt install -y "$tool"
            ;;
        git)
            echo "[+] Cloning $tool from GitHub"
            case $tool in
                "sqlmap")
                    sudo git clone https://github.com/sqlmapproject/sqlmap.git "$TOOL_DIR"
                    ;;
                "enum4linux")
                    sudo git clone https://github.com/CiscoCXSecurity/enum4linux.git "$TOOL_DIR"
                    ;;
            esac
            ;;
    esac
done

echo "[+] All tools installed and organized in $BASE_DIR"
echo "[+] Script completed successfully!"
