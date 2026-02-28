import 'package:intl/intl.dart';

class DateFormatter {
  const DateFormatter._();

  static String yMMMd(DateTime value) {
    return DateFormat.yMMMd().format(value);
  }
}
