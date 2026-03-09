# XAUUSD Scalper Bot - Mobile App Design

## Overview

A professional trading bot management application for automated XAUUSD scalping. The app provides real-time monitoring, configuration, risk management, and analytics for an MT5-integrated trading bot.

## Design Philosophy

- **Mobile-first**: Optimized for portrait orientation (9:16) and one-handed usage
- **Professional**: Clean, data-focused interface following iOS HIG standards
- **Real-time**: Live PnL, position tracking, and status updates
- **Actionable**: Quick access to critical controls (kill switch, manual override)
- **Transparent**: Clear visibility into bot logic, risk parameters, and performance metrics

## Screen List

### 1. Authentication & Onboarding
- **Login Screen**: Email/password authentication
- **Setup Wizard**: Initial bot configuration (account type, risk parameters, trading sessions)

### 2. Core Trading Screens
- **Dashboard (Home)**: Real-time PnL, current exposure, active positions, quick stats
- **Analytics**: Win rate, profit factor, max drawdown, Sharpe ratio, equity curve
- **Positions**: Active trades, layers, entry/exit prices, current P&L per position
- **Trade History**: Closed trades, session summaries, performance by session

### 3. Configuration Screens
- **Bot Settings**: Enable/disable bot, select trading sessions, time filters
- **Risk Management**: Risk per trade, daily loss limit, max trades per day, equity protection
- **Layering Config**: Martingale multiplier, max layers, exposure cap
- **Spread & Slippage**: Spread filter, slippage tolerance
- **Advanced Settings**: Internal parameters, volatility adaptation, entry/exit logic

### 4. Monitoring & Control
- **Live Feed**: Real-time trade execution log, order status, errors
- **Manual Override**: Manually enter/exit trades, adjust positions
- **Emergency Controls**: Global kill switch, pause bot, drawdown threshold shutdown
- **Session Control**: Select active trading sessions, disable during news

### 5. Backtesting & Optimization
- **Backtest Engine**: Run historical simulations with configurable date range
- **Optimization**: Parameter sweep, performance metrics comparison
- **Results Analysis**: Win rate, profit factor, max drawdown, Sharpe ratio
- **Data Management**: Import/export historical data, manage datasets

### 6. Analytics & Reporting
- **Performance Dashboard**: Equity curve, drawdown tracker, monthly/weekly summaries
- **Risk Metrics**: Current exposure, margin usage, leverage, VAR
- **Session Analytics**: Performance by session, time-of-day analysis
- **Export Reports**: PDF/CSV export of performance data

## Primary Content & Functionality

### Dashboard (Home Screen)
**Content:**
- Large PnL display (today's profit/loss, percentage)
- Current equity and account balance
- Active position count and total exposure
- Win rate (today, week, month)
- Max drawdown (current, historical)
- Status badge (Bot running/paused/error)

**Functionality:**
- Tap PnL to view detailed breakdown
- Tap positions to navigate to Positions screen
- Tap analytics to navigate to Analytics screen
- Pull-to-refresh for real-time updates
- Swipe between time periods (today, week, month, all-time)

### Positions Screen
**Content:**
- List of active positions with:
  - Instrument (XAUUSD)
  - Entry price and time
  - Current price and P&L
  - Stop loss and take profit levels
  - Layer indicator (Layer 1/2/3, etc.)
  - Risk/reward ratio
- Expandable details for each position
- Total exposure and margin usage

**Functionality:**
- Tap position to view full details and close manually
- Long-press to set custom stop loss/take profit
- Swipe to close position
- Filter by layer, session, or status

### Risk Management Screen
**Content:**
- Risk per trade (fixed amount or percentage)
- Daily loss limit (hard stop)
- Maximum trades per day
- Equity protection threshold
- Drawdown alert level
- Spread filter (minimum acceptable spread)
- Slippage tolerance (max acceptable slippage)

**Functionality:**
- Edit each parameter with validation
- Save changes immediately
- Show impact of changes (estimated max risk per trade)
- Display current usage vs. limits

### Layering Module Screen
**Content:**
- Martingale multiplier (e.g., 1.5x, 2x)
- Maximum number of layers
- Total exposure cap (% of equity)
- Smart recovery logic toggle
- Current layer count and total exposure

**Functionality:**
- Adjust multiplier with slider
- Set max layers with picker
- View exposure calculation in real-time
- Enable/disable layering strategy

### Session Control Screen
**Content:**
- Trading session toggles (Asian, European, US, etc.)
- Time-based filters (start/end times per session)
- News event calendar
- Auto-disable during high-impact news
- Current active session indicator

**Functionality:**
- Toggle sessions on/off
- Set custom time ranges
- View upcoming news events
- Enable/disable news filter

### Backtesting Screen
**Content:**
- Date range picker
- Parameter configuration (same as live settings)
- Historical data selector
- Run backtest button
- Progress indicator during backtest

**Functionality:**
- Configure backtest parameters
- Run simulation
- View results (win rate, profit factor, max drawdown, Sharpe ratio)
- Compare multiple backtest runs
- Export results

### Analytics Screen
**Content:**
- Equity curve chart (line graph)
- Drawdown chart (area chart)
- Win rate percentage
- Profit factor (gross profit / gross loss)
- Max drawdown percentage
- Sharpe ratio
- Monthly/weekly performance breakdown
- Performance by session

**Functionality:**
- Tap chart to zoom
- Swipe to change time period
- Tap metrics to see detailed breakdown
- Export data as PDF/CSV

### Manual Override Screen
**Content:**
- Current market price
- Quick entry form (quantity, stop loss, take profit)
- Quick exit form (select position, exit price)
- Pending orders list
- Order history

**Functionality:**
- Enter manual trades
- Exit positions manually
- Cancel pending orders
- View execution confirmation

### Emergency Controls Screen
**Content:**
- Global kill switch (big red button)
- Pause bot button
- Drawdown threshold shutdown toggle
- Last action timestamp
- Bot status indicator

**Functionality:**
- Activate kill switch (closes all positions, stops bot)
- Pause bot (stops new trades, keeps existing positions)
- Set drawdown threshold for auto-shutdown
- View confirmation dialog before executing

## Key User Flows

### Flow 1: Monitor Active Trading
1. User opens app → Dashboard
2. Views real-time PnL, active positions, win rate
3. Taps on position → Positions screen with details
4. Taps position details → Manual override to close if needed
5. Returns to Dashboard

### Flow 2: Configure Risk Parameters
1. User navigates to Settings tab
2. Taps Risk Management
3. Adjusts risk per trade, daily loss limit, max trades
4. Saves changes
5. Views confirmation and impact analysis

### Flow 3: Run Backtest
1. User navigates to Backtesting tab
2. Selects date range and parameters
3. Taps "Run Backtest"
4. Waits for completion
5. Views results (win rate, profit factor, max drawdown, Sharpe ratio)
6. Compares with previous runs

### Flow 4: Emergency Shutdown
1. User detects issue or market anomaly
2. Navigates to Emergency Controls
3. Taps Global Kill Switch
4. Confirms action in dialog
5. All positions closed, bot stops
6. Receives confirmation notification

### Flow 5: Session Management
1. User navigates to Session Control
2. Toggles trading sessions on/off
3. Sets custom time ranges
4. Enables news filter
5. Saves configuration
6. Bot respects new session rules

## Color Choices

**Primary Brand Colors:**
- **Primary Accent**: #1F2937 (Dark slate - professional, trustworthy)
- **Success Green**: #10B981 (Profit, positive trades)
- **Warning Orange**: #F59E0B (Risk alerts, caution)
- **Error Red**: #EF4444 (Losses, critical alerts)
- **Info Blue**: #3B82F6 (Information, neutral)

**Neutral Palette:**
- **Background**: #FFFFFF (Light) / #111827 (Dark)
- **Surface**: #F9FAFB (Light) / #1F2937 (Dark)
- **Text Primary**: #111827 (Light) / #F9FAFB (Dark)
- **Text Secondary**: #6B7280 (Light) / #9CA3AF (Dark)
- **Border**: #E5E7EB (Light) / #374151 (Dark)

**Data Visualization:**
- **Profit**: #10B981 (Green)
- **Loss**: #EF4444 (Red)
- **Neutral**: #6B7280 (Gray)
- **Highlight**: #3B82F6 (Blue)

## Navigation Structure

```
Root Layout (with Tab Bar)
├── Dashboard Tab
│   ├── Home (Dashboard)
│   ├── Positions
│   └── Trade History
├── Trading Tab
│   ├── Analytics
│   ├── Manual Override
│   └── Live Feed
├── Configuration Tab
│   ├── Bot Settings
│   ├── Risk Management
│   ├── Layering Config
│   ├── Session Control
│   └── Advanced Settings
├── Backtesting Tab
│   ├── Backtest Engine
│   ├── Optimization
│   └── Results Analysis
└── Emergency Tab
    ├── Emergency Controls
    └── Logs
```

## Interaction Patterns

### Real-time Updates
- Dashboard updates every 1 second (PnL, positions)
- Charts update every 5 seconds
- Trade history updates on new trade execution

### Haptic Feedback
- Trade execution: Medium impact
- Kill switch activation: Strong impact
- Error/alert: Notification feedback
- Button press: Light impact

### Loading States
- Skeleton loaders for initial data
- Spinner for backtest runs
- Progress indicator for long operations

### Error Handling
- Toast notifications for errors
- Retry buttons for failed operations
- Fallback UI for missing data

## Accessibility

- Large touch targets (minimum 44pt)
- High contrast text (WCAG AA compliant)
- Clear labels for all inputs
- Haptic feedback for critical actions
- Support for system text size preferences
