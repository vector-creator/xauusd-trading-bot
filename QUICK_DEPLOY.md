# Quick Deploy Checklist - XAUUSD Trading Bot

## 5-Minute Quick Start

### Prerequisites
- VPS with Ubuntu 22.04 (DigitalOcean, Linode, Vultr, etc.)
- SSH access to VPS
- Your Headway credentials (account number, password, server)

---

## Step-by-Step

### 1. Connect to VPS
```bash
ssh root@YOUR_VPS_IP
# Enter password or use SSH key
```

### 2. Run Deployment Script
```bash
# Download and run automated script
curl -fsSL https://raw.githubusercontent.com/your-repo/deploy.sh | bash
```

Or manually:
```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs npm

# Install pnpm and PM2
npm install -g pnpm pm2

# Create project directory
sudo mkdir -p /opt/xauusd-bot
cd /opt/xauusd-bot

# Copy project files (from your computer)
# scp -r /path/to/project/* root@YOUR_VPS_IP:/opt/xauusd-bot/

# Install dependencies
pnpm install

# Build
pnpm build
```

### 3. Configure Credentials
```bash
# Create .env file
cat > .env << 'EOF'
HEADWAY_ACCOUNT_NUMBER=4256099
HEADWAY_PASSWORD=#Itry001
HEADWAY_SERVER=Headway-Demo
NODE_ENV=production
PORT=3000
EOF
```

### 4. Start Bot with PM2
```bash
pm2 start "NODE_ENV=production pnpm start" --name "xauusd-bot"
pm2 save
pm2 startup
```

### 5. Verify It's Running
```bash
# Check status
pm2 status

# View logs
pm2 logs xauusd-bot

# Test API
curl http://localhost:3000/api/bot/status
```

---

## Common Commands

```bash
# View logs
pm2 logs xauusd-bot

# Restart bot
pm2 restart xauusd-bot

# Stop bot
pm2 stop xauusd-bot

# Start bot
pm2 start xauusd-bot

# Check status
pm2 status

# View detailed info
pm2 describe xauusd-bot
```

---

## Troubleshooting

| Issue | Solution |
|-------|----------|
| Bot won't start | Check logs: `pm2 logs xauusd-bot` |
| Connection failed | Verify .env credentials |
| High latency | Check VPS location (should be Europe) |
| Port already in use | `sudo lsof -i :3000` then kill process |
| Disk full | `df -h` to check, clean up logs with `pm2 flush` |

---

## Next Steps

1. ✅ Deploy to VPS
2. ⏳ Test on demo account for 2-4 weeks
3. ⏳ Monitor performance metrics
4. ⏳ Switch to live account (when confident)

---

## Support

- Full guide: See `VPS_SETUP_GUIDE.md`
- Deployment guide: See `DEPLOYMENT_GUIDE.md`
- Trading engine: See `TRADING_ENGINE.md`
- Headway integration: See `HEADWAY_INTEGRATION.md`

---

**Bot is now running 24/7! 🚀**
