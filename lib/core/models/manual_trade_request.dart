class ManualTradeRequest {
  ManualTradeRequest({
    required this.symbol,
    required this.timeframe,
    required this.direction,
    required this.lot,
    required this.entry,
    required this.sl,
    required this.tp1,
    required this.tp2,
    required this.tp3,
  });

  final String symbol;
  final String timeframe;
  final String direction;
  final double lot;
  final double entry;
  final double sl;
  final double tp1;
  final double tp2;
  final double tp3;

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'timeframe': timeframe,
      'direction': direction,
      'lot': lot,
      'entry': entry,
      'sl': sl,
      'tp1': tp1,
      'tp2': tp2,
      'tp3': tp3,
    };
  }
}

