import 'package:intl/intl.dart';

class DateFormatter {
  static String formatDate(DateTime date) {
    final utcPlus7 = date.add(const Duration(hours: 7));

    final formatter = DateFormat('dd MMMM yyyy');
    return formatter.format(utcPlus7);
  }
}
