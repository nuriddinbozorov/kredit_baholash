import 'package:intl/intl.dart';

class AppFormatters {
  AppFormatters._();

  static String currency(double amount, {String symbol = "so'm"}) {
    final f = NumberFormat('#,##0', 'uz');
    return '${f.format(amount)} $symbol';
  }

  static String percent(double value, {int decimals = 1}) {
    return '${(value * 100).toStringAsFixed(decimals)}%';
  }

  static String date(DateTime dt) => DateFormat('dd.MM.yyyy').format(dt);

  static String dateTime(DateTime dt) =>
      DateFormat('dd.MM.yyyy HH:mm').format(dt);

  static String shortDate(DateTime dt) => DateFormat('dd MMM yyyy').format(dt);

  static String riskScore(double probability) =>
      (probability * 100).round().toString();
}
