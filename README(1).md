# Enhanced VM Manager v5.0 - GitHub Codespaces & CD Mode Edition

## Overview
Advanced multi-VM manager with full GitHub Codespaces support and Continuous Deployment (CD) mode. Optimized for IDX, GitHub Codespaces, and standard Linux environments.

## New Features

### 1. GitHub Codespaces Support
- **Auto-detection**: Automatically detects Codespaces environment
- **Auto-installation**: Installs dependencies automatically in Codespaces
- **Optimized settings**: Pre-configured for Codespaces resource limits
- **Port forwarding**: Works seamlessly with Codespaces port forwarding

### 2. CD (Continuous Deployment) Mode
Complete CI/CD integration for your VMs:
- **Auto-restart**: Automatic VM restart on failure
- **Health monitoring**: Continuous health checks
- **Deployment hooks**: Custom scripts for deployment
- **Lifecycle hooks**: Pre-start, post-start, and failure hooks
- **Auto-recovery**: Configurable restart attempts

## Quick Start

### Basic Usage
```bash
# Interactive mode
./vm.sh

# Create VM quickly
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" myvm

# Start VM
./vm.sh start myvm

# View all commands
./vm.sh help
```

### GitHub Codespaces Quick Start
```bash
# In GitHub Codespaces, dependencies auto-install on first run
./vm.sh create

# Or use quick create
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" myserver
```

## CD Mode Usage

### Enable CD Mode
```bash
# Enable CD mode for a VM
./vm.sh enable-cd myvm

# Configure deployment hooks
./vm.sh config-cd myvm
```

### Configure CD Hooks
CD mode supports multiple hooks:

1. **Pre-start hook**: Runs before VM starts
2. **Post-start hook**: Runs after VM starts successfully
3. **Deployment hook**: Runs when deploying to VM
4. **Failure hook**: Runs when VM fails

Example hook configuration:
```bash
# Pre-start: Pull latest code
git pull origin main

# Deployment hook: Deploy application
scp -P 2222 app.tar.gz ubuntu@localhost:/tmp/
ssh -p 2222 ubuntu@localhost 'cd /opt && tar xzf /tmp/app.tar.gz && systemctl restart app'

# Failure hook: Send notification
curl -X POST https://hooks.slack.com/... -d '{"text":"VM myvm failed!"}'
```

### Start VM in CD Mode
```bash
# Start with monitoring and auto-restart
./vm.sh start-cd myvm

# Deploy to running VM
./vm.sh deploy myvm

# Check CD status
./vm.sh cd-status myvm
```

### CD Mode Parameters
- **Auto-restart**: Enable/disable automatic restart
- **Health check interval**: Time between health checks (default: 60s)
- **Max restart attempts**: Maximum restart tries before giving up (default: 5)
- **Hooks**: Custom shell commands to run at different stages

## Command Reference

### Basic Commands
```bash
./vm.sh list                    # List all VMs
./vm.sh create                  # Interactive VM creation
./vm.sh quick <os> [name]       # Quick create VM
./vm.sh start <vm>              # Start VM in foreground
./vm.sh startbg <vm>            # Start VM in background
./vm.sh stop <vm>               # Stop VM
./vm.sh delete <vm>             # Delete VM
./vm.sh info <vm>               # Show VM info
./vm.sh edit <vm>               # Edit VM configuration
./vm.sh monitor <vm>            # Monitor VM stats
```

### CD Mode Commands
```bash
./vm.sh enable-cd <vm>          # Enable CD mode for VM
./vm.sh disable-cd <vm>         # Disable CD mode for VM
./vm.sh config-cd <vm>          # Configure CD hooks
./vm.sh start-cd <vm>           # Start VM in CD mode
./vm.sh deploy <vm>             # Deploy to VM
./vm.sh cd-status <vm>          # Show CD status
```

### Backup & Snapshot Commands
```bash
./vm.sh backup <vm>             # Backup VM
./vm.sh restore-backup          # Restore from backup
./vm.sh list-backups            # List all backups
./vm.sh snapshot <vm>           # Create snapshot
./vm.sh snaplist <vm>           # List snapshots
./vm.sh restore <vm>            # Restore snapshot
./vm.sh clone <vm>              # Clone VM
```

### Management Commands
```bash
./vm.sh resize <vm>             # Resize disk
./vm.sh export <vm>             # Export VM to OVA
./vm.sh system                  # System info
./vm.sh oses                    # List available OSes
```

## Available Operating Systems

### Ubuntu (LTS & Latest)
- Ubuntu 18.04 LTS (Bionic)
- Ubuntu 20.04 LTS (Focal)
- Ubuntu 22.04 LTS (Jammy)
- Ubuntu 24.04 LTS (Noble)
- Ubuntu 25.04 (Plucky)

### Debian
- Debian 10 (Buster)
- Debian 11 (Bullseye)
- Debian 12 (Bookworm)
- Debian 13 (Trixie)
- Debian Sid (Unstable)

### Fedora
- Fedora 39, 40, 41

### Enterprise Linux
- CentOS Stream 9
- AlmaLinux 8, 9
- Rocky Linux 8, 9
- Oracle Linux 8, 9

### Other
- Arch Linux
- Alpine Linux (3.18-3.21)
- openSUSE Leap (15.5-15.6)
- Amazon Linux 2023

## GitHub Codespaces Integration

### Automatic Features
1. **Environment Detection**: Automatically detects Codespaces
2. **Dependency Installation**: Installs QEMU and tools automatically
3. **Port Forwarding**: SSH ports auto-forward in Codespaces
4. **Resource Optimization**: Configures appropriate CPU/RAM limits

### Port Forwarding in Codespaces
When you start a VM, Codespaces will automatically detect the SSH port and offer to forward it. You can then access your VM from anywhere:

```bash
# Start VM (default SSH port: 2222)
./vm.sh start myvm

# Codespaces will show a notification to forward port 2222
# Or manually forward in the PORTS tab

# SSH from your local machine
ssh -p 2222 ubuntu@<codespace-name>.github.dev
```

### Best Practices for Codespaces
1. Use smaller VMs (1-2 CPUs, 2-4GB RAM)
2. Use background mode for long-running VMs
3. Enable CD mode for automatic recovery
4. Use port forwarding for external access

## CD Mode Use Cases

### 1. Development Environment
```bash
# Pre-start: Update code
PRE_START_HOOK="cd /workspace && git pull"

# Post-start: Wait for services
POST_START_HOOK="sleep 30 && ssh -p 2222 ubuntu@localhost 'systemctl status app'"
```

### 2. Staging Server
```bash
# Deployment: Deploy latest build
DEPLOYMENT_HOOK="scp -P 2222 dist/* ubuntu@localhost:/var/www/html/"

# Failure: Notify team
FAILURE_HOOK="curl -X POST slack-webhook -d '{\"text\":\"Staging down!\"}'"
```

### 3. Testing Pipeline
```bash
# Pre-start: Clean environment
PRE_START_HOOK="./cleanup.sh"

# Deployment: Run tests
DEPLOYMENT_HOOK="./run_tests.sh"

# Post-start: Generate report
POST_START_HOOK="./generate_report.sh"
```

## Advanced Features

### Shared Folders
Mount host directories in VM:
```bash
# During creation or via edit
SHARED_FOLDERS="/host/path:mount_tag"

# In VM:
sudo mount -t 9p -o trans=virtio mount_tag /mnt/shared
```

### Port Forwarding
Forward additional ports:
```bash
# Format: host_port:guest_port,host_port:guest_port
PORT_FORWARDS="8080:80,3000:3000"
```

### VNC/SPICE Access
For GUI access:
```bash
# Enable VNC
VNC_PORT=5900

# Enable SPICE (better performance)
SPICE_PORT=5900

# Connect with VNC viewer or remote-viewer
```

### GPU Passthrough
Pass GPU to VM:
```bash
# Find GPU PCI address
lspci | grep VGA

# Enable in edit mode
GPU_PASSTHROUGH="01:00.0"
```

## Troubleshooting

### Issue: Dependencies not installing in Codespaces
```bash
# Manual installation
sudo apt update
sudo apt install -y qemu-system-x86 qemu-utils wget
```

### Issue: KVM not available
```bash
# Check KVM support
./vm.sh system

# VMs will run in emulation mode (slower but works)
```

### Issue: VM won't start
```bash
# Check VM status
./vm.sh info myvm

# View logs
journalctl -xe

# Try starting in foreground to see errors
./vm.sh start myvm
```

### Issue: CD mode not restarting
```bash
# Check CD status
./vm.sh cd-status myvm

# Check if monitor is running
ps aux | grep monitor_vm_cd

# Restart CD mode
./vm.sh stop myvm
./vm.sh start-cd myvm
```

## File Structure
```
~/vms/
├── *.qcow2              # VM disk images
├── *-seed.iso           # Cloud-init ISOs
├── *.conf               # VM configurations
├── *.cd.conf            # CD mode configurations
├── .backups/            # VM backups
├── .base-images/        # Cached OS images
├── .cache/              # Download cache
└── .shared/             # Shared folders
```

## Performance Tips

1. **Use KVM when available**: Check with `./vm.sh system`
2. **Optimize memory**: Don't allocate more than 50% of host RAM
3. **Use qcow2 format**: Supports snapshots and compression
4. **Enable cache mode**: Already optimized per environment
5. **Background mode**: Use for long-running VMs

## Security Notes

1. **Default passwords**: Change default passwords after VM creation
2. **SSH keys**: Consider using SSH keys instead of passwords
3. **Firewall**: Configure firewall rules in production
4. **Updates**: Regularly update VM OS and packages
5. **Backups**: Regular backups before major changes

## Examples

### Example 1: Quick Development Server
```bash
# Create Ubuntu 24.04 VM
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" devserver

# Enable CD mode
./vm.sh enable-cd devserver

# Configure deployment
./vm.sh config-cd devserver
# Set deployment hook: scp -P 2222 app.tar.gz ubuntu@localhost:/tmp/

# Start in CD mode
./vm.sh start-cd devserver

# Deploy application
./vm.sh deploy devserver
```

### Example 2: Multi-VM Setup
```bash
# Create web server
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" web

# Create database server
./vm.sh quick "Ubuntu 24.04 LTS (Noble)" db

# Start both in background
./vm.sh startbg web
./vm.sh startbg db

# Monitor status
./vm.sh info web
./vm.sh info db
```

### Example 3: Testing Pipeline
```bash
# Create test VM
./vm.sh quick "Ubuntu 22.04 LTS (Jammy)" testvm

# Enable CD with test hook
./vm.sh enable-cd testvm
./vm.sh config-cd testvm
# Deployment hook: ssh -p 2222 ubuntu@localhost 'cd /app && npm test'

# Run in CD mode
./vm.sh start-cd testvm

# Deploy and test
./vm.sh deploy testvm
```

## Support

For issues, improvements, or questions:
1. Check the troubleshooting section
2. Review command help: `./vm.sh help`
3. Check system info: `./vm.sh system`

## Credits

Enhanced VM Manager v5.0
- GitHub Codespaces support
- CD (Continuous Deployment) mode
- Full automation and monitoring
- Production-ready features

## License

Free to use and modify. Provided as-is.

---

**ONLY ALLAH CAN HELP US**
