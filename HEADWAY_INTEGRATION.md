# Headway MT5 Integration Guide

## Overview

The XAUUSD Scalping Bot now supports real Headway MT5 accounts for live trading. This guide explains how to connect your Headway account and configure the bot for automated trading.

## Architecture

### Components

1. **HeadwayAPIClient** (`server/headway-api.ts`)
   - Direct REST API connection to Headway broker
   - Real-time market data via polling
   - Order placement and management
   - Account information retrieval
   - Automatic reconnection with exponential backoff

2. **HeadwayBrokerAdapter**
   - Implements standard broker interface
   - Handles credential validation
   - Manages symbol information
   - Provides unified API for trading operations

3. **MT5BrokerAdapterWithHeadway** (`server/mt5-integration-headway.ts`)
   - Extends base MT5 adapter
   - Automatically detects Headway accounts
   - Falls back to simulated MT5 for testing
   - Seamless switching between real and demo

## Setup Instructions

### 1. Get Headway Account

1. Open account at [Headway Broker](https://headway.com)
2. Create MT5 account (Real or Demo)
3. Note your account details:
   - **Account Number**: Your login ID (e.g., 12345678)
   - **Password**: Your MT5 password
   - **Server**: Headway server name (e.g., "Headway-Demo" or "Headway-Live")

### 2. Configure Bot

Update your bot configuration with Headway credentials:

```typescript
const botConfig = {
  accountNumber: "12345678",        // Your Headway account number
  password: "your_password",         // Your MT5 password
  server: "Headway-Demo",            // or "Headway-Live" for real account
  riskConfig: {
    riskPerTrade: 2,                 // 2% risk per trade
    maxDailyLoss: 10,                // 10% daily loss limit
    maxTradesPerDay: 50,             // Max 50 trades per day
    maxOpenPositions: 5,             // Max 5 concurrent positions
    maxLayersPerPosition: 3,         // Max 3 layers per position
    layerMultiplier: 1.5,            // 50% larger on each layer
    spreadFilter: 5,                 // Max 5 pips spread
    slippageLimit: 2,                // Max 2 pips slippage
    equityProtection: 20,            // Auto-stop at 20% drawdown
  },
  symbol: "XAUUSD",
  autoStart: false,
};
```

### 3. Start Bot via API

```bash
curl -X POST http://localhost:3000/api/trpc/bot.start \
  -H "Content-Type: application/json" \
  -d '{
    "accountNumber": "12345678",
    "password": "your_password",
    "server": "Headway-Demo",
    "initialBalance": 10000,
    "riskPerTrade": 2,
    "maxDailyLoss": 10,
    "maxTradesPerDay": 50,
    "maxOpenPositions": 5
  }'
```

## Features

### Real-time Trading

- **Market Orders**: Instant execution at current market price
- **Pending Orders**: Limit and stop orders for precise entry
- **Position Management**: Modify SL/TP on existing positions
- **Position Closing**: Close full or partial positions
- **Order Cancellation**: Cancel pending orders

### Account Management

- **Account Info**: Real-time balance, equity, margin level
- **Position Tracking**: All open positions with live PnL
- **Order History**: Complete trade history with details
- **Symbol Info**: Lot sizes, spreads, commissions

### Risk Management

- **Position Sizing**: Automatic calculation based on risk
- **Daily Loss Limits**: Auto-stop if daily loss exceeded
- **Trade Limits**: Maximum trades per day
- **Equity Protection**: Auto-stop if drawdown exceeds threshold
- **Spread Filtering**: Skip trades if spread too wide

### Monitoring

- **Real-time Updates**: Price updates every second
- **Connection Status**: Automatic reconnection on disconnect
- **Error Logging**: Detailed error messages for debugging
- **Performance Metrics**: Win rate, profit factor, drawdown

## API Endpoints

### Start Bot

```
POST /api/trpc/bot.start
```

**Request:**
```json
{
  "accountNumber": "12345678",
  "password": "password",
  "server": "Headway-Demo",
  "initialBalance": 10000,
  "riskPerTrade": 2,
  "maxDailyLoss": 10,
  "maxTradesPerDay": 50,
  "maxOpenPositions": 5
}
```

**Response:**
```json
{
  "success": true,
  "message": "Bot initialized"
}
```

### Get Bot Status

```
GET /api/trpc/bot.status
```

**Response:**
```json
{
  "isRunning": true,
  "balance": 10000,
  "equity": 10050,
  "dailyPnL": 50,
  "dailyTrades": 5,
  "openPositions": 2,
  "winRate": 0.6,
  "profitFactor": 2.5,
  "lastSignal": {
    "type": "buy",
    "strength": 0.85,
    "reason": "Momentum + Volatility Breakout"
  }
}
```

### Get Positions

```
GET /api/trpc/bot.positions
```

**Response:**
```json
[
  {
    "id": "123456",
    "symbol": "XAUUSD",
    "side": "buy",
    "entryPrice": 2050,
    "quantity": 10,
    "stopLoss": 2048,
    "takeProfit": 2055,
    "layer": 1,
    "pnl": 20,
    "pnlPercent": 0.098
  }
]
```

### Close Position

```
POST /api/trpc/bot.closePosition
```

**Request:**
```json
{
  "positionId": "123456"
}
```

### Emergency Stop

```
POST /api/trpc/bot.emergencyStop
```

## Connection Details

### Headway API Endpoint

- **Base URL**: `https://api.headway.com/v1`
- **Authentication**: Bearer token (obtained after login)
- **Rate Limit**: 100 requests per minute
- **Timeout**: 10 seconds per request

### Real-time Price Updates

The bot uses polling (1-second intervals) for price updates. For production, consider implementing WebSocket connection:

```typescript
// Future WebSocket implementation
const ws = new WebSocket('wss://stream.headway.com/v1/quotes');
ws.on('message', (tick) => {
  // Handle real-time price updates
});
```

## Troubleshooting

### Connection Failed

**Error**: `Authentication failed`
- Verify account number is correct
- Check password is correct
- Ensure server name matches Headway server
- Check internet connection

**Error**: `Connection timeout`
- Check firewall settings
- Verify Headway API is accessible
- Try connecting with demo account first

### Trading Issues

**Error**: `Insufficient margin`
- Reduce position size
- Lower risk per trade
- Check account leverage
- Verify account has sufficient balance

**Error**: `Invalid symbol`
- Verify symbol is "XAUUSD"
- Check symbol is available on your account
- Ensure account has trading permissions

**Error**: `Order rejected`
- Check spread is within limits
- Verify position size is valid
- Ensure stop loss is set
- Check daily trade limit not exceeded

### Performance Issues

**Slow order execution**
- Check internet latency
- Reduce polling frequency
- Consider dedicated VPS
- Monitor Headway server status

**Frequent disconnections**
- Increase reconnection attempts
- Check network stability
- Monitor VPS resources
- Review error logs

## Best Practices

### Before Live Trading

1. **Test on Demo First**
   - Run bot on demo account for 2+ weeks
   - Verify all trades execute correctly
   - Monitor performance metrics
   - Adjust risk parameters

2. **Validate Configuration**
   - Test credential validation
   - Verify order placement works
   - Check position management
   - Test emergency stop

3. **Monitor Closely**
   - Watch first 10 trades manually
   - Verify PnL calculations
   - Check spread and slippage
   - Monitor connection status

### During Live Trading

1. **Daily Monitoring**
   - Check bot status every morning
   - Review daily PnL
   - Monitor open positions
   - Verify connection is stable

2. **Risk Management**
   - Never exceed risk limits
   - Monitor equity drawdown
   - Keep emergency stop ready
   - Maintain trading journal

3. **Performance Tracking**
   - Log all trades
   - Calculate metrics daily
   - Review strategy performance
   - Adjust parameters as needed

## Security

### Credential Protection

- **Never share credentials**: Keep account password secret
- **Use demo first**: Test on demo before live
- **Encrypt storage**: Credentials stored encrypted
- **Session tokens**: Automatically managed and refreshed

### Account Safety

- **Daily loss limits**: Automatic shutdown on losses
- **Equity protection**: Auto-stop on drawdown
- **Position limits**: Maximum concurrent positions
- **Emergency stop**: Manual kill switch always available

## Support

For issues or questions:

1. Check error logs in bot console
2. Review connection status
3. Verify Headway API status
4. Contact Headway support
5. Review this documentation

## Next Steps

1. **Set up Headway account** (if not already done)
2. **Test on demo account** for 2+ weeks
3. **Optimize parameters** based on demo results
4. **Start live trading** with small position sizes
5. **Monitor closely** and adjust as needed

## Disclaimer

This bot is provided for educational and automated trading purposes. Trading involves risk. Past performance does not guarantee future results. Always test thoroughly on demo accounts before live trading. Use proper risk management and never risk more than you can afford to lose.
