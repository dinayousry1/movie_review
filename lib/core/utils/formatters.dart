import 'package:intl/intl.dart';

abstract final class Formatters {
  static String duration(int minutes) {
    final hours = minutes ~/ 60;
    final rest = minutes % 60;
    if (hours == 0) return '${rest}m';
    return rest == 0 ? '${hours}h' : '${hours}h ${rest}m';
  }

  static String date(DateTime date) => DateFormat.yMMMd().format(date);

  static String rating(double value) => value.toStringAsFixed(1);
}
