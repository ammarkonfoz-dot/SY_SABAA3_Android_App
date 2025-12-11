class EngineState {
  EngineState({
    required this.engineOnline,
    required this.mt5Connected,
    required this.telegramConnected,
    required this.balance,
    required this.equity,
    required this.drawdownPct,
    required this.autoTrade,
    required this.middleMode,
    required this.smartLockEnabled,
    required this.currentSymbol,
    required this.currentTimeframe,
    required this.fusionScore,
    required this.schoolsEnabled,
  });

  final bool engineOnline;
  final bool mt5Connected;
  final bool telegramConnected;
  final double balance;
  final double equity;
  final double drawdownPct;
  final bool autoTrade;
  final bool middleMode;
  final bool smartLockEnabled;
  final String currentSymbol;
  final String currentTimeframe;
  final double fusionScore;
  final Map<String, bool> schoolsEnabled;

  factory EngineState.fromJson(Map<String, dynamic> json) {
    return EngineState(
      engineOnline: json['engineOnline'] ?? false,
      mt5Connected: json['mt5Connected'] ?? false,
      telegramConnected: json['telegramConnected'] ?? false,
      balance: (json['balance'] ?? 0).toDouble(),
      equity: (json['equity'] ?? 0).toDouble(),
      drawdownPct: (json['drawdownPct'] ?? 0).toDouble(),
      autoTrade: json['autoTrade'] ?? false,
      middleMode: json['middleMode'] ?? false,
      smartLockEnabled: json['smartLockEnabled'] ?? false,
      currentSymbol: json['currentSymbol'] ?? '-',
      currentTimeframe: json['currentTimeframe'] ?? '-',
      fusionScore: (json['fusionScore'] ?? 0).toDouble(),
      schoolsEnabled: Map<String, bool>.from(json['schoolsEnabled'] ?? {}),
    );
  }
}

