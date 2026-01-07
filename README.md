# Static Site Server

Deploy a static website to a remote Linux server using Nginx and rsync for automated deployment.

**Project Link**: [https://roadmap.sh/projects/static-site-server](https://roadmap.sh/projects/static-site-server)

## Overview

This project teaches you how to set up a web server and deploy static content using **rsync** - a powerful file synchronization tool. You'll automate deployments with a simple shell script that syncs your local files to a remote server.

## Learning Objectives

- Set up a remote Linux server with SSH access
- Install and configure Nginx web server
- **Use rsync for efficient file synchronization and deployment**
- **Automate deployments with shell scripts**
- Understand the basics of web server deployment

## Requirements

- Remote Linux server (DigitalOcean, AWS, or any cloud provider)
- SSH access configured
- Nginx installed on the remote server
- rsync installed locally and on the server

## Quick Start

### 1. Server Setup

```bash
# Connect to your server
ssh user@your-server-ip

# Install Nginx
sudo apt update && sudo apt install nginx -y
sudo systemctl start nginx
```

### 2. Understanding rsync

**rsync** is a fast, versatile file copying tool that can synchronize files between local and remote systems. It's perfect for deployment because it only transfers changed files.

**Basic rsync syntax:**
```bash
rsync [options] source destination
```

**Common options:**
- `-a`: Archive mode (preserves permissions, timestamps)
- `-v`: Verbose (shows progress)
- `-z`: Compress data during transfer
- `--delete`: Remove files on destination that don't exist in source
- `--exclude`: Skip specific files/directories

### 3. Deploy with rsync

**Manual deployment:**
```bash
rsync -avz --delete \
    --exclude 'deploy.sh' \
    --exclude '.git' \
    ./ user@your-server-ip:/var/www/html/
```

**Automated deployment with deploy.sh:**

```bash
#!/bin/bash

SERVER_USER="your-username"
SERVER_IP="your-server-ip"
REMOTE_PATH="/var/www/html"

rsync -avz --delete \
    --exclude 'deploy.sh' \
    --exclude '.git' \
    --exclude 'README.md' \
    ./ $SERVER_USER@$SERVER_IP:$REMOTE_PATH/

echo "✓ Deployment completed!"
```

Make it executable and run:
```bash
chmod +x deploy.sh
./deploy.sh
```

## rsync Deployment Workflow

1. **Make changes** to your static site locally
2. **Test locally** in your browser
3. **Run deploy script** to sync changes to server
4. **Verify** changes live at `http://your-server-ip`

## Why rsync?

- **Efficient**: Only transfers changed files
- **Fast**: Uses compression and delta-transfer algorithm
- **Reliable**: Preserves file permissions and timestamps
- **Flexible**: Powerful exclude/include patterns
- **Safe**: Use `--dry-run` to preview changes before applying

## Advanced rsync Usage

**Dry run (preview changes without applying):**
```bash
rsync -avzn --delete ./ user@server:/var/www/html/
```

**Show progress:**
```bash
rsync -avz --progress ./ user@server:/var/www/html/
```

**Exclude multiple patterns:**
```bash
rsync -avz --delete \
    --exclude '*.log' \
    --exclude 'node_modules' \
    --exclude '.env' \
    ./ user@server:/var/www/html/
```

## Troubleshooting

**Permission denied:**
```bash
# On server, fix permissions
sudo chown -R $USER:$USER /var/www/html
```

**SSH connection issues:**
```bash
# Use SSH key
rsync -avz -e "ssh -i ~/.ssh/your-key" ./ user@server:/path/
```

## Resources

- [rsync Manual](https://linux.die.net/man/1/rsync)
- [Nginx Documentation](https://nginx.org/en/docs/)

---

**Skills**: Linux, Nginx, SSH, rsync, Shell Scripting
