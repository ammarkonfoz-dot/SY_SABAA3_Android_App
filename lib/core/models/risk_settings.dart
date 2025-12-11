class RiskSettings {
  RiskSettings({
    required this.riskPct,
    required this.maxLot,
    required this.rr,
    required this.dailyDrawdownLimit,
    required this.dailyProfitLock,
  });

  final double riskPct;
  final double maxLot;
  final double rr;
  final double dailyDrawdownLimit;
  final double dailyProfitLock;

  factory RiskSettings.fromJson(Map<String, dynamic> json) {
    return RiskSettings(
      riskPct: (json['riskPct'] ?? 0).toDouble(),
      maxLot: (json['maxLot'] ?? 0).toDouble(),
      rr: (json['rr'] ?? 0).toDouble(),
      dailyDrawdownLimit: (json['dailyDrawdownLimit'] ?? 0).toDouble(),
      dailyProfitLock: (json['dailyProfitLock'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'riskPct': riskPct,
      'maxLot': maxLot,
      'rr': rr,
      'dailyDrawdownLimit': dailyDrawdownLimit,
      'dailyProfitLock': dailyProfitLock,
    };
  }

  RiskSettings copyWith({
    double? riskPct,
    double? maxLot,
    double? rr,
    double? dailyDrawdownLimit,
    double? dailyProfitLock,
  }) {
    return RiskSettings(
      riskPct: riskPct ?? this.riskPct,
      maxLot: maxLot ?? this.maxLot,
      rr: rr ?? this.rr,
      dailyDrawdownLimit: dailyDrawdownLimit ?? this.dailyDrawdownLimit,
      dailyProfitLock: dailyProfitLock ?? this.dailyProfitLock,
    );
  }
}

