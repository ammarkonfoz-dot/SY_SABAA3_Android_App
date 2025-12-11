# SY SABAA3 — Android App
You are an expert senior Flutter engineer and mobile UI/UX architect.  
Your task is to build a complete Android application called:

👉 **SY SABAA3 – Institutional Trading Engine (Android Client)**

This app does NOT contain any trading logic.  
The logic already runs on my backend engine (FastAPI + MT5) hosted on a VPS.

Your job: build a clean, modern, institutional mobile UI that connects to backend APIs.

====================================================
# 1 — TECHNOLOGY
====================================================

- Flutter (latest stable)
- Dart
- dio (HTTP client)
- shared_preferences (to save base URL + settings)
- State management → choose **Riverpod** and use it consistently
- RTL Arabic UI
- Neon dark institutional theme (similar to my SY SABAA3 dashboard)

====================================================
# 2 — APP STRUCTURE
====================================================

Create the following folder structure:

lib/
 ├─ main.dart  
 ├─ app.dart  
 ├─ core/
 │    ├─ theme/
 │    ├─ api/
 │    ├─ models/
 │    └─ utils/
 └─ features/
      ├─ dashboard/
      ├─ signals/
      ├─ trades/
      ├─ risk/
      └─ settings/
      └─ shared_widgets/

====================================================
# 3 — BACKEND API (assume these endpoints exist)
====================================================

Base URL (user configurable):  
`https://MY_ENGINE_DOMAIN.com`

API to implement:

GET  /dashboard/live_state  
GET  /open_trades.json  
GET  /signals.json  
POST /engine/start  
POST /engine/stop  
POST /autotrade/toggle  
POST /toggle/middle  
POST /smartlock/toggle  
POST /risk/update  
POST /trade/manual  

Implement an ApiClient class with Dio and proper error handling.

====================================================
# 4 — DATA MODELS (create in /core/models/)
====================================================

EngineState:
- engineOnline (bool)
- mt5Connected (bool)
- telegramConnected (bool)
- balance, equity, drawdownPct
- autoTrade, middleMode, smartLockEnabled
- currentSymbol, currentTimeframe
- fusionScore (0–100)
- schoolsEnabled (map: Trend, Momentum, Volume, Volatility, SMC, Time, Behavior)

RiskSettings:
- riskPct
- maxLot
- rr
- dailyDrawdownLimit
- dailyProfitLock

TradeSignal:
- symbol, timeframe, direction
- entry, sl, tp1, tp2, tp3
- qualityScore
- time

OpenTrade:
- symbol, direction, lot
- entry, sl, tp1, tp2, tp3
- profit
- openTime

ManualTradeRequest:
- symbol
- timeframe
- direction
- lot
- entry, sl, tp1, tp2, tp3

====================================================
# 5 — MAIN SCREENS (BOTTOM NAVIGATION)
====================================================

Tabs:
1) الرئيسية — Dashboard  
2) الإشارات — Signals  
3) الصفقات — Trades  
4) الإعدادات — Settings  

====================================================
# 6 — SCREEN DETAILS
====================================================

### Dashboard
Show:
- Engine status (online/offline)
- MT5 & Telegram indicators
- Balance, equity, drawdown
- Toggles:
  - Auto Trade
  - Middle Mode
  - Smart Lock
- Schools switches (Trend, Momentum, Volume, Volatility, SMC, Time, Behavior)
- Fusion Score big progress bar
- Latest signal card

### Signals
- List of signals
- Filter by symbol / timeframe
- Card for each signal (BUY/SELL in colors)
- Tap → details bottom sheet

### Trades
Two tabs:
1. **Open Trades** → list of current trades  
2. **Manual Trade Form**:
   - symbol dropdown
   - timeframe selection (M5/M15/M30/H1/H4/D1)
   - direction (BUY/SELL)
   - entry/sl/tp1/tp2/tp3/lot
   - submit button → POST /trade/manual

### Settings
- Base URL input + save
- Test connection button
- Risk settings (riskPct, maxLot, rr, dailyDrawdownLimit, dailyProfitLock)
- Save → POST /risk/update

====================================================
# 7 — THEME REQUIREMENTS
====================================================

Dark navy background  
Neon cyan/green borders  
Rounded containers  
Arabic labels  
Bold fonts  
Institutional professional look  

====================================================
# 8 — IMPLEMENTATION REQUIREMENTS
====================================================

- Every API call must show loading + handle errors with snakbars.
- Build all screens fully (not wireframes).
- Use Riverpod for all state management.
- Write placeholder JSON in comments if needed, but code must run.
- Organize code cleanly with service → controller → UI architecture.

====================================================
# 9 — DELIVERABLES
====================================================

Generate the FULL Flutter project files:
- pubspec.yaml with dependencies
- all .dart files
- all UI screens
- ApiClient implementation
- Models
- Controllers using Riverpod
- Bottom navigation
- Neon theme

====================================================
# 10 — START NOW
====================================================

Begin by generating:
1) **pubspec.yaml**
2) **main.dart**
3) **app.dart**
4) Folder structure with placeholder files
5) Neon dark theme

Then continue building every screen and API layer until the full app is complete.
