# VPS Setup Guide - XAUUSD Trading Bot

## Overview

This guide walks you through setting up your trading bot on a VPS (Virtual Private Server) for 24/7 automated trading.

---

## Part 1: Choose a VPS Provider

### Recommended Providers

| Provider | Cost | Location | Latency to Headway | Best For |
|----------|------|----------|-------------------|----------|
| **DigitalOcean** | $5-6/mo | Frankfurt, London | 10-20ms | Best value, easy setup |
| **Linode** | $5-24/mo | Frankfurt, London | 10-20ms | Reliable, good support |
| **Vultr** | $2.50-6/mo | Multiple EU | 15-25ms | Cheapest, good performance |
| **AWS EC2** | $5-20/mo | Multiple EU | 10-20ms | Most reliable, scalable |
| **Hetzner** | €3-5/mo | Germany | 5-15ms | Cheapest, fastest |

### Minimum Requirements

- **CPU:** 1 core (2+ recommended)
- **RAM:** 512MB (1GB+ recommended)
- **Storage:** 10GB SSD
- **OS:** Ubuntu 22.04 LTS
- **Bandwidth:** 1GB/month (bot uses ~100MB/month)

### Recommended Specs

- **CPU:** 2 cores
- **RAM:** 2GB
- **Storage:** 20GB SSD
- **Location:** Europe (Frankfurt, London, or Amsterdam)

---

## Part 2: Create VPS Account

### Example: DigitalOcean

1. Go to https://www.digitalocean.com
2. Click "Sign Up"
3. Create account with email
4. Add payment method
5. Click "Create" → "Droplets"
6. Select:
   - **Image:** Ubuntu 22.04 x64
   - **Size:** $5/month (1GB RAM, 1 CPU)
   - **Region:** Frankfurt or London (closest to Headway)
   - **Authentication:** SSH Key (recommended) or Password
7. Click "Create Droplet"
8. Wait 1-2 minutes for droplet to be created
9. Copy the IP address (e.g., 192.168.1.100)

### Get SSH Access

**Option A: SSH Key (Recommended)**
```bash
# Copy SSH key to clipboard
cat ~/.ssh/id_rsa.pub

# Paste into DigitalOcean during droplet creation
```

**Option B: Password**
- DigitalOcean will email you the root password
- Save it securely

---

## Part 3: Connect to VPS

### On Your Computer

**Linux/Mac:**
```bash
# Connect via SSH
ssh root@YOUR_VPS_IP

# Example:
ssh root@192.168.1.100
```

**Windows (using PuTTY):**
1. Download PuTTY: https://www.putty.org
2. Enter Host: YOUR_VPS_IP
3. Port: 22
4. Click "Open"
5. Login as: root
6. Password: (from email or SSH key)

**Windows (using WSL):**
```bash
# In Windows Subsystem for Linux
ssh root@YOUR_VPS_IP
```

---

## Part 4: Deploy Bot (Automated)

### Option A: Automated Script (Easiest)

1. **Download deployment script:**
```bash
# On your VPS
cd /tmp
wget https://raw.githubusercontent.com/your-repo/deploy.sh
chmod +x deploy.sh
```

Or manually copy the script:
```bash
# On your computer
scp deploy.sh root@YOUR_VPS_IP:/tmp/
```

2. **Run deployment script:**
```bash
# On your VPS
sudo bash /tmp/deploy.sh
```

3. **Follow prompts** and answer questions

4. **Edit configuration:**
```bash
nano /opt/xauusd-bot/.env
```

Update:
```
HEADWAY_ACCOUNT_NUMBER=4256099
HEADWAY_PASSWORD=#Itry001
HEADWAY_SERVER=Headway-Demo
```

5. **Restart bot:**
```bash
pm2 restart xauusd-bot
```

### Option B: Manual Setup (Step-by-Step)

#### Step 1: Update System
```bash
sudo apt update && sudo apt upgrade -y
```

#### Step 2: Install Node.js 22
```bash
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs
node --version  # Should show v22.x.x
```

#### Step 3: Install pnpm
```bash
npm install -g pnpm
pnpm --version
```

#### Step 4: Install PM2
```bash
npm install -g pm2
pm2 --version
```

#### Step 5: Create Project Directory
```bash
sudo mkdir -p /opt/xauusd-bot
sudo chown $USER:$USER /opt/xauusd-bot
cd /opt/xauusd-bot
```

#### Step 6: Copy Project Files
```bash
# On your computer, copy files to VPS:
scp -r /path/to/xauusd-trading-bot-app/* root@YOUR_VPS_IP:/opt/xauusd-bot/

# Or if you have git:
git clone https://github.com/your-repo/xauusd-trading-bot-app.git /opt/xauusd-bot
cd /opt/xauusd-bot
```

#### Step 7: Install Dependencies
```bash
cd /opt/xauusd-bot
pnpm install
```

#### Step 8: Create .env File
```bash
cat > .env << 'EOF'
HEADWAY_ACCOUNT_NUMBER=4256099
HEADWAY_PASSWORD=#Itry001
HEADWAY_SERVER=Headway-Demo
NODE_ENV=production
PORT=3000
EOF
```

#### Step 9: Build Project
```bash
pnpm build
```

#### Step 10: Start with PM2
```bash
pm2 start "NODE_ENV=production pnpm start" --name "xauusd-bot"
pm2 save
pm2 startup
```

#### Step 11: Verify Bot is Running
```bash
pm2 status
pm2 logs xauusd-bot
```

---

## Part 5: Verify Deployment

### Check Bot Status
```bash
# View process status
pm2 status

# View logs
pm2 logs xauusd-bot

# Get bot API status
curl http://localhost:3000/api/bot/status
```

### Expected Output
```json
{
  "isRunning": true,
  "balance": 10000,
  "equity": 10000,
  "dailyPnL": 0,
  "dailyTrades": 0,
  "openPositions": 0,
  "winRate": 0,
  "profitFactor": 0,
  "uptime": 1234567,
  "connectionInfo": {
    "broker": "Headway",
    "accountNumber": "4256099",
    "websocketLatency": 75,
    "lastUpdate": 1709724000000
  }
}
```

### Check Logs for Errors
```bash
pm2 logs xauusd-bot | grep -i "error\|started\|connected"
```

---

## Part 6: Configure Firewall (Optional but Recommended)

### UFW Firewall Setup
```bash
# Enable firewall
sudo ufw enable

# Allow SSH
sudo ufw allow 22/tcp

# Allow API access (optional, only if accessing from outside)
sudo ufw allow 3000/tcp

# Check status
sudo ufw status
```

---

## Part 7: Monitor Bot

### View Real-time Logs
```bash
pm2 logs xauusd-bot
```

### Check Specific Errors
```bash
pm2 logs xauusd-bot | grep "error"
pm2 logs xauusd-bot | grep "Order"
pm2 logs xauusd-bot | grep "WebSocket"
```

### Get Bot Statistics
```bash
curl http://localhost:3000/api/bot/status | jq .
```

### Restart Bot
```bash
pm2 restart xauusd-bot
```

### Stop Bot
```bash
pm2 stop xauusd-bot
```

### Start Bot
```bash
pm2 start xauusd-bot
```

---

## Part 8: Access Mobile Dashboard

### From Your Phone

1. **On the VPS, get the IP:**
```bash
hostname -I
# Example: 192.168.1.100
```

2. **On your phone, open browser:**
```
http://192.168.1.100:3000
```

Or if you have a domain:
```
http://your-domain.com:3000
```

3. **View bot status and trading data**

---

## Part 9: Troubleshooting

### Bot Won't Start
```bash
# Check logs
pm2 logs xauusd-bot

# Check if port 3000 is in use
sudo lsof -i :3000

# Kill process on port 3000 if needed
sudo kill -9 $(lsof -t -i:3000)

# Restart bot
pm2 restart xauusd-bot
```

### Connection to Headway Failed
```bash
# Check credentials in .env
cat .env | grep HEADWAY

# Test connection
curl -X GET https://api.headway.com/v1/health

# Check internet connection
ping 8.8.8.8
```

### High Latency
```bash
# Check WebSocket latency
pm2 logs xauusd-bot | grep "latency"

# If > 200ms, consider:
# - Changing VPS location closer to Headway
# - Upgrading VPS specs
# - Checking internet connection
```

### Disk Space Full
```bash
# Check disk usage
df -h

# Clean up logs
pm2 flush

# Remove old files
rm -rf /tmp/*
```

---

## Part 10: Maintenance

### Daily
- Check bot logs: `pm2 logs xauusd-bot`
- Monitor trading performance
- Verify positions are closing correctly

### Weekly
- Review performance metrics
- Check for any errors in logs
- Verify WebSocket latency is < 100ms

### Monthly
- Update system: `sudo apt update && sudo apt upgrade`
- Backup .env file
- Review risk settings
- Check account balance

### Before Going Live
- Run on demo for 2-4 weeks
- Test emergency stop
- Verify all features work
- Monitor performance metrics
- Test manual position closing

---

## Part 11: Going Live

Once you're confident with demo trading:

1. **Create live Headway account**

2. **Update .env:**
```bash
nano .env

# Change:
HEADWAY_ACCOUNT_NUMBER=<your-live-account>
HEADWAY_PASSWORD=<your-live-password>
HEADWAY_SERVER=Headway-Live
```

3. **Reduce risk settings** (edit `server/bot-auto-start.ts`):
```typescript
riskPerTrade: 0.5,      // Start with 0.5% instead of 2%
maxDailyLoss: 5,        // 5% instead of 10%
maxTradesPerDay: 20,    // 20 instead of 50
```

4. **Rebuild and restart:**
```bash
cd /opt/xauusd-bot
pnpm build
pm2 restart xauusd-bot
```

5. **Monitor closely** for first 24 hours

---

## Useful Commands

```bash
# View all processes
pm2 list

# View specific process
pm2 describe xauusd-bot

# View real-time logs
pm2 logs xauusd-bot

# Clear logs
pm2 flush

# Restart bot
pm2 restart xauusd-bot

# Stop bot
pm2 stop xauusd-bot

# Start bot
pm2 start xauusd-bot

# Delete process
pm2 delete xauusd-bot

# Save PM2 state
pm2 save

# Restore PM2 state on reboot
pm2 startup

# Check system resources
top

# Check disk space
df -h

# Check memory usage
free -h

# Check running processes
ps aux | grep node
```

---

## Support

If you encounter issues:

1. Check logs: `pm2 logs xauusd-bot`
2. Verify credentials in `.env`
3. Check internet connection: `ping 8.8.8.8`
4. Verify Headway API is accessible: `curl https://api.headway.com/v1/health`
5. Restart bot: `pm2 restart xauusd-bot`

---

## Security Checklist

- [ ] Changed root password
- [ ] Enabled SSH key authentication
- [ ] Disabled password SSH login
- [ ] Enabled firewall (UFW)
- [ ] Installed fail2ban for brute force protection
- [ ] Set up automatic security updates
- [ ] Backed up .env file securely
- [ ] Enabled 2FA on Headway account
- [ ] Monitored account activity regularly

---

Good luck with your XAUUSD trading bot! 🚀
