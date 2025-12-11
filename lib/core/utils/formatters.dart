import 'package:intl/intl.dart';

final _currencyFormat = NumberFormat.currency(symbol: '\$');
final _percentFormat = NumberFormat.decimalPercentPattern(decimalDigits: 1);
final _numberFormat = NumberFormat('#,##0.##');

String formatMoney(double value) => _currencyFormat.format(value);
String formatPercent(double value) => _percentFormat.format(value / 100);
String formatNumber(double value) => _numberFormat.format(value);
String formatDateTime(DateTime time) => DateFormat('yyyy/MM/dd HH:mm').format(time);

