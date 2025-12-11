class TradeSignal {
  TradeSignal({
    required this.symbol,
    required this.timeframe,
    required this.direction,
    required this.entry,
    required this.sl,
    required this.tp1,
    required this.tp2,
    required this.tp3,
    required this.qualityScore,
    required this.time,
  });

  final String symbol;
  final String timeframe;
  final String direction;
  final double entry;
  final double sl;
  final double tp1;
  final double tp2;
  final double tp3;
  final double qualityScore;
  final DateTime time;

  factory TradeSignal.fromJson(Map<String, dynamic> json) {
    return TradeSignal(
      symbol: json['symbol'] ?? '-',
      timeframe: json['timeframe'] ?? '-',
      direction: json['direction'] ?? '-',
      entry: (json['entry'] ?? 0).toDouble(),
      sl: (json['sl'] ?? 0).toDouble(),
      tp1: (json['tp1'] ?? 0).toDouble(),
      tp2: (json['tp2'] ?? 0).toDouble(),
      tp3: (json['tp3'] ?? 0).toDouble(),
      qualityScore: (json['qualityScore'] ?? 0).toDouble(),
      time: DateTime.tryParse(json['time'] ?? '') ?? DateTime.now(),
    );
  }
}

