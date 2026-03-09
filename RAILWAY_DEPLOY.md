# Deploy XAUUSD Trading Bot to Railway.app (FREE)

## Overview

Railway.app is the **easiest and fastest way** to deploy your bot for free. No credit card required, 24/7 uptime, automatic deployments from GitHub.

**Time to Deploy:** 5 minutes  
**Cost:** FREE  
**Uptime:** 99%+  

---

## Step 1: Create Railway Account

1. Go to https://railway.app
2. Click "Start Free"
3. Choose "GitHub" or "Email" signup
4. Complete signup

---

## Step 2: Prepare Your Project

### Option A: Use GitHub (Recommended)

1. **Create GitHub repository:**
   - Go to https://github.com/new
   - Name: `xauusd-trading-bot`
   - Make it **Public**
   - Click "Create repository"

2. **Upload your project to GitHub:**
   ```bash
   # On your computer
   cd /path/to/xauusd-trading-bot-app
   
   git init
   git add .
   git commit -m "Initial commit: XAUUSD trading bot"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/xauusd-trading-bot.git
   git push -u origin main
   ```

3. **Verify on GitHub:**
   - Go to https://github.com/YOUR_USERNAME/xauusd-trading-bot
   - Should see all your files

### Option B: Deploy Without GitHub

You can upload a ZIP file directly to Railway (skip to Step 3)

---

## Step 3: Deploy to Railway

### Method A: GitHub Integration (Easiest)

1. **Log in to Railway:** https://railway.app/dashboard
2. **Click "New Project"**
3. **Select "Deploy from GitHub"**
4. **Select your repository:** `xauusd-trading-bot`
5. **Click "Deploy Now"**
6. **Wait 2-3 minutes** for deployment

### Method B: Direct Upload

1. **Log in to Railway:** https://railway.app/dashboard
2. **Click "New Project"**
3. **Select "Empty Project"**
4. **Click "Add Service"** → **"Docker"**
5. **Upload your project files**

---

## Step 4: Configure Environment Variables

1. **In Railway dashboard, go to your project**
2. **Click the service** (should be named `xauusd-bot` or similar)
3. **Go to "Variables" tab**
4. **Add these environment variables:**

```
HEADWAY_ACCOUNT_NUMBER=4256099
HEADWAY_PASSWORD=#Itry001
HEADWAY_SERVER=Headway-Demo
NODE_ENV=production
PORT=3000
```

5. **Click "Save"**

---

## Step 5: Deploy

1. **Click "Deploy"** button
2. **Wait for deployment** (should take 2-5 minutes)
3. **Check logs** to verify it's running

---

## Step 6: Get Your Bot URL

1. **In Railway dashboard, click your service**
2. **Go to "Settings" tab**
3. **Look for "Public URL"** or **"Domain"**
4. **Copy the URL** (e.g., `https://xauusd-bot-production.up.railway.app`)

---

## Step 7: Verify Bot is Running

### Check Status via API

```bash
# Replace with your Railway URL
curl https://YOUR_RAILWAY_URL/api/bot/status

# Example:
curl https://xauusd-bot-production.up.railway.app/api/bot/status
```

**Expected response:**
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

### View Logs

1. **In Railway dashboard, click your service**
2. **Go to "Logs" tab**
3. **Should see:**
   ```
   [api] server listening on port 3000
   [Bot] Initializing bot with account: 4256099
   [Bot] Trading bot started successfully
   ```

---

## Step 8: Access Mobile Dashboard

### From Your Phone

1. **Open browser on your phone**
2. **Go to:** `https://YOUR_RAILWAY_URL`
3. **You should see the trading dashboard**

---

## Monitoring Your Bot

### View Logs
- Railway Dashboard → Your Service → "Logs" tab

### Check Status
```bash
curl https://YOUR_RAILWAY_URL/api/bot/status
```

### Monitor Performance
- Open mobile dashboard
- Watch PnL, positions, and metrics update in real-time

---

## Troubleshooting

### Bot Won't Start

**Check logs:**
1. Railway Dashboard → Service → "Logs"
2. Look for error messages

**Common issues:**
- `Error: Not connected to Headway` - Check credentials in Variables
- `Port already in use` - Railway handles this automatically
- `Module not found` - Rebuild: Click "Redeploy"

### Redeploy Bot

1. **Make changes to code**
2. **Push to GitHub:**
   ```bash
   git add .
   git commit -m "Update bot configuration"
   git push
   ```
3. **Railway auto-deploys** (2-5 minutes)

Or manually:
1. Railway Dashboard → Service → "Redeploy"

### Check Environment Variables

1. Railway Dashboard → Service → "Variables"
2. Verify all variables are set correctly

---

## Updating Your Bot

### Update Code

1. **Make changes locally**
2. **Commit and push to GitHub:**
   ```bash
   git add .
   git commit -m "Update trading parameters"
   git push origin main
   ```
3. **Railway auto-deploys** (2-5 minutes)

### Update Credentials

1. Railway Dashboard → Service → "Variables"
2. Update `HEADWAY_ACCOUNT_NUMBER`, `HEADWAY_PASSWORD`, etc.
3. Click "Save" → Railway auto-restarts bot

### Update Risk Settings

1. **Edit `server/bot-auto-start.ts`**
2. **Change risk config:**
   ```typescript
   const riskConfig: RiskConfig = {
     riskPerTrade: 2,           // Change this
     maxDailyLoss: 10,          // Change this
     // ... other settings
   };
   ```
3. **Commit and push:**
   ```bash
   git add server/bot-auto-start.ts
   git commit -m "Update risk settings"
   git push
   ```
4. **Railway auto-deploys**

---

## Railway Limitations & Solutions

| Limitation | Impact | Solution |
|-----------|--------|----------|
| 500 hours/month | ~16 hours/day | Enough for trading bot |
| Shared resources | Slower than VPS | Acceptable for scalping |
| Free tier restarts | Bot restarts weekly | Auto-restart via PM2 |
| No static IP | Can't whitelist IP | Not needed for trading |

---

## Going Live (Demo → Live)

Once you're confident with demo trading:

1. **Update credentials:**
   - Railway Dashboard → Variables
   - Change `HEADWAY_ACCOUNT_NUMBER` to live account
   - Change `HEADWAY_PASSWORD` to live password
   - Change `HEADWAY_SERVER` to `Headway-Live`

2. **Reduce risk:**
   - Edit `server/bot-auto-start.ts`
   - Set `riskPerTrade: 0.5` (instead of 2%)
   - Set `maxDailyLoss: 5` (instead of 10%)

3. **Deploy:**
   ```bash
   git add server/bot-auto-start.ts
   git commit -m "Switch to live trading with reduced risk"
   git push
   ```

4. **Monitor closely** for first 24 hours

---

## Useful Railway Commands

### Via Railway CLI

```bash
# Install Railway CLI
npm install -g @railway/cli

# Login
railway login

# Link to project
railway link

# View logs
railway logs

# View environment variables
railway variables

# Set variable
railway variables set HEADWAY_ACCOUNT_NUMBER=4256099

# Deploy
railway deploy
```

---

## Free Tier Details

**What you get:**
- ✅ 500 hours/month (enough for 24/7 bot)
- ✅ 5GB storage
- ✅ 512MB RAM
- ✅ Automatic deployments from GitHub
- ✅ 24/7 uptime monitoring
- ✅ Free SSL certificate
- ✅ Public URL

**What you don't get:**
- ❌ Custom domain (but free Railway domain works)
- ❌ Priority support
- ❌ Advanced monitoring

---

## Monitoring Dashboard

### Check Bot Status

```bash
# Get bot status
curl https://YOUR_RAILWAY_URL/api/bot/status | jq .

# Get health check
curl https://YOUR_RAILWAY_URL/api/health
```

### View Logs in Real-time

```bash
# Using Railway CLI
railway logs --follow

# Or check in Railway Dashboard
# Service → Logs tab
```

---

## Next Steps

1. ✅ Create GitHub account (if needed)
2. ✅ Push project to GitHub
3. ✅ Deploy to Railway
4. ✅ Configure environment variables
5. ⏳ Test bot on demo account
6. ⏳ Monitor performance for 2-4 weeks
7. ⏳ Switch to live account (when confident)

---

## Support

- Railway Docs: https://docs.railway.app
- Railway Community: https://railway.app/community
- Your project logs: Railway Dashboard → Service → Logs

---

## Summary

| Step | Time | Action |
|------|------|--------|
| 1 | 2 min | Create Railway account |
| 2 | 2 min | Push project to GitHub |
| 3 | 3 min | Deploy to Railway |
| 4 | 1 min | Set environment variables |
| 5 | 2 min | Verify bot is running |
| **Total** | **~10 min** | **Bot is live!** |

**Your XAUUSD trading bot is now running 24/7 on Railway! 🚀**

---

## Costs

**Railway Free Tier:**
- 500 hours/month = $0
- Perfect for trading bot (runs 24/7)
- No credit card required

**When to upgrade:**
- If you need more than 500 hours/month
- If you need more than 512MB RAM
- If you need priority support

---

Good luck! Your bot is now deployed and trading! 📈
