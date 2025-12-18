# Changelog - VM Manager v5.0

## What's New in v5.0

### Major Features Added

#### 1. GitHub Codespaces Support
- **Auto-detection**: Automatically detects when running in GitHub Codespaces
- **Auto-installation**: Dependencies install automatically on first run
- **Optimized configuration**: Pre-configured settings for Codespaces environment
- **Port forwarding integration**: Seamless integration with Codespaces port forwarding
- **Resource optimization**: Automatically adjusts CPU/RAM based on Codespace size

#### 2. CD (Continuous Deployment) Mode
Complete CI/CD integration:
- **Auto-restart**: Automatic VM restart on failure
- **Health monitoring**: Continuous health checks with configurable intervals
- **Deployment hooks**: Custom scripts for application deployment
- **Lifecycle hooks**:
  - Pre-start hook: Runs before VM starts
  - Post-start hook: Runs after successful start
  - Deployment hook: Runs during deployment
  - Failure hook: Runs on VM failure
- **Auto-recovery**: Configurable max restart attempts
- **Background monitoring**: Dedicated monitor process for each VM

#### 3. Enhanced Commands

**New CLI Commands:**
- `enable-cd <vm>` - Enable CD mode for a VM
- `disable-cd <vm>` - Disable CD mode
- `config-cd <vm>` - Configure CD hooks and settings
- `start-cd <vm>` - Start VM in CD mode with monitoring
- `deploy <vm>` - Deploy to VM using configured hooks
- `cd-status <vm>` - Show CD mode status and configuration

**Enhanced Menu:**
- Option 16: Enable CD Mode
- Option 17: Start CD Mode
- Option 18: CD Status
- Option 19: Deploy to VM

### Improvements

#### Environment Detection
- Detects IDX/Firebase Studio environment
- Detects GitHub Codespaces environment
- Detects standard Linux environments
- Shows detected mode in header

#### Dependency Management
- Auto-installation in Codespaces
- Better error messages for missing dependencies
- Quiet installation with minimal output

#### Port Management
- Enhanced port forwarding for Codespaces
- Automatic port discovery
- Better port conflict resolution

#### User Experience
- Updated header showing environment mode (Standard/IDX/Codespaces)
- More detailed status messages
- Better error handling
- Improved help documentation

### Technical Changes

#### New Functions
- `auto_install_dependencies()` - Automatic dependency installation
- `enable_cd_mode()` - Enable CD mode for VM
- `disable_cd_mode()` - Disable CD mode
- `configure_cd_hooks()` - Configure CD hooks interactively
- `start_vm_cd_mode()` - Start VM with CD mode enabled
- `monitor_vm_cd()` - Background monitoring process
- `deploy_to_vm()` - Deploy application to VM
- `show_cd_status()` - Display CD mode status

#### New Configuration Files
- `.cd.conf` - CD mode configuration per VM
- `.cd.pid` - Monitor process PID file

#### Environment Variables
- `CODESPACES` - GitHub Codespaces detection
- `GITHUB_CODESPACE_TOKEN` - Alternative Codespaces detection
- `CODESPACES_ENV` - Internal Codespaces flag
- `CD_MODE` - CD mode status flag

### Documentation

#### New Files
- `README.md` - Complete documentation
- `CODESPACES_GUIDE.md` - GitHub Codespaces quick start guide
- `CHANGELOG.md` - This file
- `install.sh` - Quick installation script

#### Updated Content
- Comprehensive examples
- Use case scenarios
- Troubleshooting guide
- Best practices
- Security notes

### Configuration

#### CD Mode Settings
```bash
CD_ENABLED=true
CD_AUTO_RESTART=true
CD_HEALTH_CHECK_INTERVAL=60
CD_MAX_RESTARTS=5
CD_DEPLOYMENT_HOOK=""
CD_PRE_START_HOOK=""
CD_POST_START_HOOK=""
CD_FAILURE_HOOK=""
```

### Use Cases

#### Development
- Auto-restart development VMs
- Quick deployment of code changes
- Integration with git workflows

#### Staging
- Automated deployment pipelines
- Health monitoring
- Failure notifications

#### Testing
- Automated test execution
- Clean environment setup
- Test result collection

#### Production
- High availability with auto-restart
- Deployment automation
- Monitoring and alerting

### Breaking Changes
None - Fully backward compatible with existing VM configurations

### Bug Fixes
- Improved port availability checking
- Better error handling in cloud-init generation
- Fixed memory calculation for edge cases
- Enhanced process detection

### Performance
- Optimized for Codespaces resource limits
- Better cache mode selection
- Improved startup time
- Reduced resource consumption

### Security
- Password generation improvements
- Better SSH configuration
- Secure default settings
- Hook command validation

### Compatibility
- Ubuntu 18.04 - 25.04
- Debian 10 - 13
- Fedora 39 - 41
- RHEL-based (CentOS, Alma, Rocky, Oracle)
- Arch Linux
- Alpine Linux
- openSUSE

### Known Issues
- KVM not available in Codespaces (expected - uses emulation)
- Some hooks may require StrictHostKeyChecking=no for first run
- Large VMs may be slow in Codespaces free tier

### Future Enhancements
- Web UI for VM management
- Kubernetes integration
- Container deployment support
- Multi-host clustering
- Advanced networking options
- Terraform provider

### Migration Guide

#### From Previous Versions
No migration needed - all existing VMs work as-is.

To enable CD mode on existing VM:
```bash
./vm.sh enable-cd existingvm
./vm.sh config-cd existingvm
./vm.sh start-cd existingvm
```

### Thanks
- QEMU project for virtualization
- Cloud-init for VM initialization
- GitHub for Codespaces platform
- All users and contributors

---

## Previous Versions

### v4.x
- Advanced features (snapshots, backup, export)
- GPU passthrough
- USB device support
- Multiple network modes

### v3.x
- VM editing capabilities
- Monitoring features
- Shared folders

### v2.x
- Multiple OS support
- Cloud-init integration
- Port forwarding

### v1.x
- Basic VM creation
- Start/stop functionality
- Simple management

---

**Version**: 5.0
**Release Date**: 2025
**License**: Free to use and modify
**Author**: Enhanced VM Manager Team

ONLY ALLAH CAN HELP US
