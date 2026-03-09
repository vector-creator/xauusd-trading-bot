# XAUUSD Scalping Trading Engine Documentation

## Overview

The XAUUSD Scalping Trading Engine is a production-ready automated trading system designed for high-frequency scalping on the XAUUSD (Gold/USD) pair. It combines advanced market analysis, risk management, and order execution into a unified platform.

## Architecture

### Core Components

1. **Trading Engine** (`server/trading-engine.ts`)
   - Market analysis and signal generation
   - Volatility calculation
   - Position sizing based on risk
   - Performance metrics tracking

2. **MT5 Integration** (`server/mt5-integration.ts`)
   - Real-time connection to MetaTrader 5
   - Order placement and management
   - Account information retrieval
   - Price feed subscription

3. **Bot Service** (`server/bot-service.ts`)
   - Orchestrates trading engine and MT5 integration
   - Manages position lifecycle
   - Implements layering strategy
   - Handles emergency stops

## Trading Strategy

### Signal Generation

The engine uses three complementary strategies:

#### 1. Momentum Scalping
- Detects rapid price movements
- Enters in the direction of momentum
- Quick exits (5-15 minute holds)
- Strength threshold: 0.6+

#### 2. Mean Reversion
- Identifies overbought/oversold conditions
- Counter-trend entries
- Requires low volatility environment
- Deviation threshold: 0.7 standard deviations

#### 3. Volatility Breakout
- Enters on volatility spikes
- Follows breakout direction
- Adapts to market conditions
- Combines with momentum for confirmation

### Entry Criteria

```typescript
Signal Type: "buy" | "sell" | "none"
Strength: 0-1 (confidence level)
Risk/Reward Ratio: Minimum 1:1
Spread Filter: Max 5 pips
Signal Confirmation: Multiple indicators aligned
```

### Exit Rules

Positions are closed when:
1. **Take Profit Hit** - Target price reached
2. **Stop Loss Hit** - Risk limit exceeded
3. **Time-Based Exit** - 15-minute maximum hold
4. **Emergency Stop** - Manual intervention

## Risk Management

### Configuration Parameters

```typescript
interface RiskConfig {
  riskPerTrade: number;        // 0-5% of equity per trade
  maxDailyLoss: number;        // % of starting equity
  maxTradesPerDay: number;     // Daily trade limit
  maxOpenPositions: number;    // Concurrent positions
  maxLayersPerPosition: number; // Martingale layers
  layerMultiplier: number;     // Size multiplier (1.5 = +50%)
  spreadFilter: number;        // Max spread in pips
  slippageLimit: number;       // Max slippage tolerance
  equityProtection: number;    // Drawdown threshold for auto-stop
}
```

### Position Sizing

Position size is calculated using the Kelly Criterion variant:

```
Position Size = (Risk Amount / Risk Per Unit)
Risk Amount = Account Balance × (Risk Per Trade %)
Risk Per Unit = |Entry Price - Stop Loss|
```

### Daily Limits

- **Max Daily Loss**: Stops trading if daily loss exceeds threshold
- **Max Trades Per Day**: Prevents over-trading
- **Max Open Positions**: Controls exposure
- **Equity Protection**: Auto-stops if drawdown exceeds limit

## Layering Strategy

### Controlled Martingale

The bot can add layers (additional positions) to average down:

```
Layer 1: Base position size
Layer 2: Base × 1.5
Layer 3: Base × 2.25
...
```

### Layering Rules

- Maximum 3 layers per position
- Total exposure cap: 50% of equity
- Only on winning trends
- Automatic position consolidation

## API Endpoints

### Bot Control

```typescript
// Start bot
POST /api/trpc/bot.start
{
  accountNumber: "12345678",
  password: "password",
  server: "Forex.com-Demo",
  initialBalance: 10000,
  riskPerTrade: 2,
  maxDailyLoss: 10,
  maxTradesPerDay: 50,
  maxOpenPositions: 5
}

// Get status
GET /api/trpc/bot.status

// Get positions
GET /api/trpc/bot.positions

// Close position
POST /api/trpc/bot.closePosition
{ positionId: "123456" }

// Emergency stop
POST /api/trpc/bot.emergencyStop
```

## Performance Metrics

### Tracked Metrics

- **Win Rate**: Percentage of winning trades
- **Profit Factor**: Total wins / Total losses
- **Max Drawdown**: Largest peak-to-trough decline
- **Sharpe Ratio**: Risk-adjusted returns
- **Daily PnL**: Profit/loss per day
- **Trade Count**: Number of trades executed

### Real-time Updates

Status updates are emitted every second with:
- Current balance and equity
- Open positions and PnL
- Daily statistics
- Signal information

## Integration with Mobile App

### Real-time Dashboard

The mobile app displays:
- Live account balance
- Current equity
- Open positions with PnL
- Daily statistics
- Active signals
- Connection status

### Manual Controls

Users can:
- Start/stop the bot
- Manually close positions
- Modify stop-loss/take-profit
- Trigger emergency stop
- View trade history
- Adjust risk parameters

## Backtesting

### Historical Data Requirements

- Minimum 3 years of XAUUSD data
- 1-minute candles for accuracy
- Bid/ask prices for slippage calculation
- Volume data for liquidity analysis

### Optimization

The engine can optimize parameters:
- Risk per trade (0.5% - 5%)
- Layering multiplier (1.2 - 2.0)
- Volatility thresholds
- Entry/exit levels

## Security & Safety

### Account Protection

- Encrypted credential storage
- Session token management
- Automatic reconnection
- Connection heartbeat

### Trade Safety

- Order validation before execution
- Slippage checks
- Spread monitoring
- Margin level alerts

### Emergency Protocols

- Manual kill switch
- Automatic position closure on disconnect
- Daily loss limit enforcement
- Equity protection threshold

## Deployment

### Requirements

- Node.js 18+
- MT5 Account (Real or Demo)
- Stable internet connection
- VPS (recommended for 24/7 operation)

### Setup

```bash
# Install dependencies
pnpm install

# Configure environment
export MT5_ACCOUNT="12345678"
export MT5_PASSWORD="password"
export MT5_SERVER="Forex.com-Demo"

# Start bot
pnpm dev:server
```

### Monitoring

Monitor bot health via:
- Real-time dashboard
- WebSocket status updates
- Error logs
- Trade history
- Performance reports

## Best Practices

### Before Live Trading

1. **Demo Testing**: Run on demo account for 2+ weeks
2. **Parameter Optimization**: Backtest with historical data
3. **Risk Validation**: Verify all limits are set correctly
4. **Connection Testing**: Ensure stable MT5 connection
5. **Manual Testing**: Execute test trades manually first

### During Live Trading

1. **Monitor Daily**: Check dashboard regularly
2. **Watch Spreads**: Monitor for unusual spread widening
3. **Track PnL**: Review daily performance
4. **Adjust Limits**: Modify risk parameters as needed
5. **Keep Logs**: Maintain detailed trading records

### Risk Management

1. Start with small account size
2. Use demo account for testing
3. Never risk more than 2% per trade
4. Set daily loss limits
5. Use emergency stop button
6. Monitor news events
7. Adjust strategy for market conditions

## Troubleshooting

### Connection Issues

**Problem**: Bot can't connect to MT5
- Check account number and password
- Verify server name is correct
- Ensure internet connection is stable
- Check firewall settings

**Problem**: Frequent disconnections
- Increase reconnect attempts
- Check VPS stability
- Monitor network latency
- Consider using dedicated VPS

### Trading Issues

**Problem**: No trades being executed
- Check signal strength threshold
- Verify spread is within limits
- Confirm daily trade limit not reached
- Review risk parameters

**Problem**: Excessive slippage
- Reduce position size
- Increase slippage limit
- Trade during high liquidity hours
- Use limit orders instead of market

## Support & Feedback

For issues or feature requests, refer to the GitHub repository or contact support.

## Disclaimer

This trading bot is provided for educational purposes. Trading involves risk. Past performance does not guarantee future results. Always test on demo accounts first and use proper risk management.
