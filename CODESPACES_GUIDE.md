# GitHub Codespaces Quick Start Guide

## Getting Started in GitHub Codespaces

This VM manager is fully optimized for GitHub Codespaces with automatic setup and configuration.

## 1. First Time Setup

```bash
# Give execute permission (if needed)
chmod +x vm.sh

# Run the script - it will auto-install dependencies
./vm.sh

# Dependencies (QEMU, wget, etc.) install automatically!
```

## 2. Create Your First VM

### Option A: Quick Create (Recommended)
```bash
# Create Ubuntu 24.04 VM with defaults
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" myvm

# Start the VM
./vm.sh startbg myvm

# Wait 30-60 seconds for cloud-init to complete
sleep 60

# Connect via SSH
ssh -p 2222 ubuntu@localhost
# Password: ubuntu
```

### Option B: Interactive Create
```bash
# Launch interactive menu
./vm.sh

# Select option 1 (Create VM)
# Choose your OS and configure settings
```

## 3. Port Forwarding in Codespaces

When you start a VM, Codespaces automatically detects open ports:

1. **VM starts** → Codespaces shows "Open in Browser" notification
2. **Click notification** or go to **PORTS** tab
3. **Port 2222** (SSH) will be listed
4. **Right-click** → Make Public (for external access)
5. **Copy forwarded address**: `your-codespace.github.dev`

### Access from Your Local Machine
```bash
# Get the forwarded URL from Codespaces PORTS tab
# Example: fluffy-space-giggle-5xw7rq5j6ph9446-2222.app.github.dev

# SSH from your laptop/desktop
ssh -p 2222 ubuntu@fluffy-space-giggle-5xw7rq5j6ph9446-2222.app.github.dev
```

## 4. Enable CD Mode for Auto-Recovery

CD mode provides automatic restart and monitoring:

```bash
# Enable CD mode
./vm.sh enable-cd myvm

# Configure hooks (optional)
./vm.sh config-cd myvm

# Start in CD mode (auto-restart enabled)
./vm.sh start-cd myvm

# Check CD status
./vm.sh cd-status myvm
```

## 5. Deploy Applications

### Simple Deployment Example
```bash
# Enable CD mode first
./vm.sh enable-cd myvm

# Configure deployment hook
./vm.sh config-cd myvm
# When prompted for "Deployment hook", enter:
# scp -P 2222 -o StrictHostKeyChecking=no app.tar.gz ubuntu@localhost:/tmp/ && ssh -p 2222 ubuntu@localhost 'cd /opt && tar xzf /tmp/app.tar.gz'

# Deploy
./vm.sh deploy myvm
```

## 6. Common Operations

### List All VMs
```bash
./vm.sh list
```

### Check VM Status
```bash
./vm.sh info myvm
```

### Stop VM
```bash
./vm.sh stop myvm
```

### Create Snapshot (Backup Point)
```bash
./vm.sh snapshot myvm
# Enter snapshot name: before-update
```

### Restore Snapshot
```bash
./vm.sh restore myvm
# Enter snapshot name: before-update
```

### Backup VM
```bash
./vm.sh backup myvm
# Creates compressed backup in ~/vms/.backups/
```

## 7. Resource Management in Codespaces

### Check Available Resources
```bash
./vm.sh system
```

### Recommended VM Sizes
- **2-core Codespace**: 1 CPU, 2GB RAM for VM
- **4-core Codespace**: 2 CPUs, 4GB RAM for VM
- **8-core Codespace**: 4 CPUs, 8GB RAM for VM

### Adjust VM Resources
```bash
./vm.sh edit myvm
# Select option 1 (Memory) or 2 (CPUs)
# Stop and restart VM for changes to take effect
```

## 8. Multiple VMs

Run multiple VMs simultaneously:

```bash
# Create VMs
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" web
./vm.sh quick "Ubuntu 22.04 LTS (Jammy)" db
./vm.sh quick "Debian 12 (Bookworm)" cache

# Start all in background
./vm.sh startbg web
./vm.sh startbg db
./vm.sh startbg cache

# Check status
./vm.sh list

# Each VM gets a unique SSH port (2222, 2223, 2224, etc.)
```

## 9. Available Operating Systems

Quick reference for `quick` command:

```bash
# Ubuntu
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" myvm
./vm.sh quick "Ubuntu 22.04 LTS (Jammy)" myvm
./vm.sh quick "Ubuntu 20.04 LTS (Focal)" myvm

# Debian
./vm.sh quick "Debian 12 (Bookworm)" myvm
./vm.sh quick "Debian 11 (Bullseye)" myvm

# Fedora
./vm.sh quick "Fedora 41" myvm

# Enterprise
./vm.sh quick "AlmaLinux 9" myvm
./vm.sh quick "Rocky Linux 9" myvm

# Lightweight
./vm.sh quick "Alpine Linux 3.21" myvm

# Full list
./vm.sh oses
```

## 10. CD Mode Deployment Examples

### Example 1: Web Application Deployment
```bash
# Create and enable CD mode
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" webapp
./vm.sh enable-cd webapp

# Configure deployment hook
./vm.sh config-cd webapp
# Deployment hook:
scp -P 2222 -o StrictHostKeyChecking=no dist/* ubuntu@localhost:/var/www/html/
ssh -p 2222 ubuntu@localhost 'sudo systemctl restart nginx'

# Start in CD mode
./vm.sh start-cd webapp

# Deploy
./vm.sh deploy webapp
```

### Example 2: Docker Container Deployment
```bash
# Create VM
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" docker-host
./vm.sh enable-cd docker-host

# Configure deployment
./vm.sh config-cd docker-host
# Deployment hook:
ssh -p 2222 ubuntu@localhost 'docker pull myapp:latest && docker-compose up -d'

# Start and deploy
./vm.sh start-cd docker-host
./vm.sh deploy docker-host
```

### Example 3: Python Application
```bash
# Create VM
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" python-app
./vm.sh enable-cd python-app

# Configure deployment
./vm.sh config-cd python-app
# Deployment hook:
scp -P 2222 -r app/ ubuntu@localhost:/opt/myapp/
ssh -p 2222 ubuntu@localhost 'cd /opt/myapp && pip install -r requirements.txt && sudo systemctl restart myapp'

# Deploy
./vm.sh start-cd python-app
./vm.sh deploy python-app
```

## 11. Troubleshooting

### Dependencies Not Installing
```bash
# Manual installation
sudo apt update
sudo apt install -y qemu-system-x86 qemu-utils wget curl socat genisoimage
```

### Port Already in Use
```bash
# The script auto-assigns available ports
# Check assigned port:
./vm.sh info myvm
```

### VM Not Accessible After Start
```bash
# Wait 60 seconds for cloud-init
sleep 60

# Check if VM is running
./vm.sh info myvm

# Try connecting
ssh -p 2222 ubuntu@localhost
```

### Out of Space
```bash
# Check disk usage
df -h

# Clean up old VMs
./vm.sh delete oldvm

# Remove backups
rm -rf ~/vms/.backups/*

# Clear cache
rm -rf ~/vms/.cache/*
```

### KVM Not Available
This is normal in Codespaces. VMs will run in emulation mode (slower but functional).

```bash
# Check status
./vm.sh system
# Will show: "KVM not available - VMs will run in emulation mode"
```

## 12. Best Practices

1. **Start VMs in background**: Use `startbg` for better resource usage
2. **Use snapshots**: Before major changes, create snapshots
3. **Enable CD mode**: For production workloads needing auto-recovery
4. **Regular backups**: Backup important VMs weekly
5. **Monitor resources**: Check `./vm.sh system` regularly
6. **Stop unused VMs**: Free up resources when not needed
7. **Use appropriate sizes**: Don't over-allocate resources

## 13. Quick Reference Card

```bash
# Create VM
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" vm1

# Start VM
./vm.sh startbg vm1

# Enable CD mode
./vm.sh enable-cd vm1

# Start with CD
./vm.sh start-cd vm1

# Deploy
./vm.sh deploy vm1

# Check status
./vm.sh info vm1
./vm.sh cd-status vm1

# Stop VM
./vm.sh stop vm1

# Backup
./vm.sh backup vm1

# Delete
./vm.sh delete vm1
```

## 14. Advanced: GitHub Actions Integration

You can integrate this with GitHub Actions:

```yaml
name: Deploy to VM

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Setup VM Manager
        run: |
          chmod +x vm.sh
          ./vm.sh quick "Ubuntu 24.04 LTS (Noble)" deploy-vm
          ./vm.sh enable-cd deploy-vm

      - name: Configure Deployment
        run: |
          ./vm.sh config-cd deploy-vm <<EOF
          0
          EOF

      - name: Deploy Application
        run: ./vm.sh deploy deploy-vm
```

## 15. Tips & Tricks

### Alias for Quick Access
```bash
# Add to ~/.bashrc in Codespaces
alias vm='~/vps123/vm.sh'

# Usage
vm list
vm start myvm
```

### Auto-start on Codespace Launch
```bash
# Add to ~/.bashrc
if [ -f ~/vms/myvm.conf ]; then
  ~/vps123/vm.sh startbg myvm 2>/dev/null &
fi
```

### SSH Config for Easy Access
```bash
# Add to ~/.ssh/config
Host myvm
    HostName localhost
    Port 2222
    User ubuntu
    StrictHostKeyChecking no

# Usage
ssh myvm
```

## Support

- View all commands: `./vm.sh help`
- System information: `./vm.sh system`
- Available OSes: `./vm.sh oses`
- Full documentation: See `README.md`

---

**Happy VM management in GitHub Codespaces!**
