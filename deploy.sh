#!/bin/bash

###############################################################################
# XAUUSD Trading Bot - Automated VPS Deployment Script
# 
# Usage: bash deploy.sh
# 
# This script will:
# 1. Update system packages
# 2. Install Node.js 22 and pnpm
# 3. Clone the project
# 4. Install dependencies
# 5. Configure environment variables
# 6. Set up PM2 for process management
# 7. Start the bot
###############################################################################

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Functions
print_header() {
    echo -e "\n${BLUE}═══════════════════════════════════════════════════════${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}═══════════════════════════════════════════════════════${NC}\n"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    print_error "This script must be run as root (use: sudo bash deploy.sh)"
    exit 1
fi

print_header "XAUUSD Trading Bot - VPS Deployment"

# Step 1: Update system
print_header "Step 1: Updating System Packages"
apt update && apt upgrade -y
print_success "System packages updated"

# Step 2: Install Node.js 22
print_header "Step 2: Installing Node.js 22"
if ! command -v node &> /dev/null; then
    curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
    apt install -y nodejs
    print_success "Node.js 22 installed"
else
    print_warning "Node.js already installed: $(node --version)"
fi

# Step 3: Install pnpm
print_header "Step 3: Installing pnpm"
if ! command -v pnpm &> /dev/null; then
    npm install -g pnpm
    print_success "pnpm installed"
else
    print_warning "pnpm already installed: $(pnpm --version)"
fi

# Step 4: Install PM2
print_header "Step 4: Installing PM2"
if ! command -v pm2 &> /dev/null; then
    npm install -g pm2
    print_success "PM2 installed"
else
    print_warning "PM2 already installed"
fi

# Step 5: Create project directory
print_header "Step 5: Setting Up Project Directory"
PROJECT_DIR="/opt/xauusd-bot"

if [ ! -d "$PROJECT_DIR" ]; then
    mkdir -p "$PROJECT_DIR"
    print_success "Created project directory: $PROJECT_DIR"
else
    print_warning "Project directory already exists"
fi

cd "$PROJECT_DIR"

# Step 6: Clone or copy project
print_header "Step 6: Preparing Project Files"

if [ -d ".git" ]; then
    print_info "Pulling latest changes..."
    git pull origin main
else
    print_warning "Git repository not found. Please manually copy project files to $PROJECT_DIR"
    print_info "You can use: scp -r /path/to/xauusd-trading-bot-app/* root@YOUR_VPS_IP:$PROJECT_DIR/"
    read -p "Press Enter once you've copied the files..."
fi

print_success "Project files ready"

# Step 7: Install dependencies
print_header "Step 7: Installing Dependencies"
pnpm install
print_success "Dependencies installed"

# Step 8: Configure environment variables
print_header "Step 8: Configuring Environment Variables"

if [ ! -f ".env" ]; then
    print_info "Creating .env file..."
    cat > .env << 'EOF'
# Headway Account Configuration
HEADWAY_ACCOUNT_NUMBER=4256099
HEADWAY_PASSWORD=#Itry001
HEADWAY_SERVER=Headway-Demo

# Server Configuration
NODE_ENV=production
PORT=3000

# Database (optional - for future features)
# DATABASE_URL=postgresql://user:password@localhost:5432/xauusd_bot
EOF
    print_success ".env file created"
    print_warning "⚠️  IMPORTANT: Edit .env with your actual Headway credentials!"
    print_info "nano .env  (to edit)"
else
    print_warning ".env file already exists"
fi

# Step 9: Build project
print_header "Step 9: Building Project"
pnpm build
print_success "Project built successfully"

# Step 10: Set up PM2
print_header "Step 10: Setting Up PM2 Process Manager"

# Stop existing bot if running
pm2 delete xauusd-bot 2>/dev/null || true

# Start bot with PM2
pm2 start "NODE_ENV=production pnpm start" --name "xauusd-bot" --instances 1 --exec-mode fork
pm2 save
pm2 startup

print_success "Bot started with PM2"

# Step 11: Display status
print_header "Step 11: Bot Status"
sleep 2
pm2 status

# Step 12: Display next steps
print_header "Deployment Complete! ✓"

echo -e "${GREEN}Your XAUUSD trading bot is now running!${NC}\n"

print_info "Bot Status: $(pm2 describe xauusd-bot | grep 'status' | awk '{print $NF}')"
print_info "Project Directory: $PROJECT_DIR"
print_info "Process Manager: PM2"

echo ""
print_header "Next Steps"

echo -e "${YELLOW}1. Edit Configuration:${NC}"
echo "   nano $PROJECT_DIR/.env"
echo "   (Update HEADWAY_ACCOUNT_NUMBER, HEADWAY_PASSWORD, HEADWAY_SERVER)"
echo ""

echo -e "${YELLOW}2. View Bot Logs:${NC}"
echo "   pm2 logs xauusd-bot"
echo ""

echo -e "${YELLOW}3. Check Bot Status:${NC}"
echo "   curl http://localhost:3000/api/bot/status"
echo ""

echo -e "${YELLOW}4. Monitor Dashboard:${NC}"
echo "   Access the mobile app dashboard to see real-time trading data"
echo ""

echo -e "${YELLOW}5. Restart Bot:${NC}"
echo "   pm2 restart xauusd-bot"
echo ""

echo -e "${YELLOW}6. Stop Bot:${NC}"
echo "   pm2 stop xauusd-bot"
echo ""

echo -e "${YELLOW}7. View All Processes:${NC}"
echo "   pm2 list"
echo ""

print_header "Important Notes"

echo -e "${RED}⚠️  SECURITY:${NC}"
echo "   - Never commit .env to git"
echo "   - Use strong passwords"
echo "   - Enable firewall rules"
echo "   - Keep system updated"
echo ""

echo -e "${RED}⚠️  TESTING:${NC}"
echo "   - Run on DEMO account first"
echo "   - Test for 2-4 weeks before live trading"
echo "   - Monitor performance metrics"
echo "   - Verify emergency stop works"
echo ""

echo -e "${RED}⚠️  MONITORING:${NC}"
echo "   - Check logs regularly: pm2 logs"
echo "   - Monitor bot status: curl http://localhost:3000/api/bot/status"
echo "   - Set up alerts for errors"
echo "   - Keep backups of configuration"
echo ""

print_success "Deployment script completed!"
