#!/bin/bash
# VM Manager Quick Install Script
# Optimized for GitHub Codespaces and Linux systems

set -e

echo "================================================"
echo "VM Manager v5.0 - Quick Install"
echo "================================================"
echo

# Make script executable
chmod +x vm.sh

# Check if running in Codespaces
if [[ -n "${CODESPACES:-}" ]] || [[ -n "${GITHUB_CODESPACE_TOKEN:-}" ]]; then
    echo "✓ GitHub Codespaces detected"
    echo "✓ Dependencies will auto-install on first run"
    echo
    echo "Quick Start:"
    echo "  ./vm.sh quick \"Ubuntu 24.04 LTS (Noble)\" myvm"
    echo "  ./vm.sh startbg myvm"
    echo "  ssh -p 2222 ubuntu@localhost"
    echo
    echo "For detailed guide: cat CODESPACES_GUIDE.md"
else
    echo "Installing dependencies..."

    # Detect package manager
    if command -v apt-get &>/dev/null; then
        sudo apt-get update -qq
        sudo apt-get install -y -qq qemu-system-x86 qemu-utils wget curl socat genisoimage
        echo "✓ Dependencies installed"
    elif command -v dnf &>/dev/null; then
        sudo dnf install -y qemu-kvm qemu-img wget curl socat genisoimage
        echo "✓ Dependencies installed"
    elif command -v yum &>/dev/null; then
        sudo yum install -y qemu-kvm qemu-img wget curl socat genisoimage
        echo "✓ Dependencies installed"
    else
        echo "⚠ Unable to detect package manager"
        echo "Please install manually: qemu-system-x86, qemu-utils, wget"
    fi
fi

echo
echo "================================================"
echo "Installation Complete!"
echo "================================================"
echo
echo "Get started:"
echo "  ./vm.sh                  # Interactive mode"
echo "  ./vm.sh help             # View all commands"
echo "  ./vm.sh oses             # List available OSes"
echo
echo "Quick create VM:"
echo "  ./vm.sh quick \"Ubuntu 24.04 LTS (Noble)\" myvm"
echo
echo "Documentation:"
echo "  README.md               # Full documentation"
echo "  CODESPACES_GUIDE.md    # GitHub Codespaces guide"
echo
