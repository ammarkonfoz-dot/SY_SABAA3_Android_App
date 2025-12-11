class OpenTrade {
  OpenTrade({
    required this.symbol,
    required this.direction,
    required this.lot,
    required this.entry,
    required this.sl,
    required this.tp1,
    required this.tp2,
    required this.tp3,
    required this.profit,
    required this.openTime,
  });

  final String symbol;
  final String direction;
  final double lot;
  final double entry;
  final double sl;
  final double tp1;
  final double tp2;
  final double tp3;
  final double profit;
  final DateTime openTime;

  factory OpenTrade.fromJson(Map<String, dynamic> json) {
    return OpenTrade(
      symbol: json['symbol'] ?? '-',
      direction: json['direction'] ?? '-',
      lot: (json['lot'] ?? 0).toDouble(),
      entry: (json['entry'] ?? 0).toDouble(),
      sl: (json['sl'] ?? 0).toDouble(),
      tp1: (json['tp1'] ?? 0).toDouble(),
      tp2: (json['tp2'] ?? 0).toDouble(),
      tp3: (json['tp3'] ?? 0).toDouble(),
      profit: (json['profit'] ?? 0).toDouble(),
      openTime: DateTime.tryParse(json['openTime'] ?? '') ?? DateTime.now(),
    );
  }
}

