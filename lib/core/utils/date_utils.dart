import 'package:intl/intl.dart';

abstract final class AppDateUtils {
  static String toApiDate(DateTime date) =>
      DateFormat('yyyy-MM-dd').format(date);

  static String formatKickoffTime(String utcDate) {
    final dt = DateTime.parse(utcDate).toLocal();
    return DateFormat('HH:mm').format(dt);
  }

  static String formatMatchDate(String utcDate) {
    final dt = DateTime.parse(utcDate).toLocal();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final matchDay = DateTime(dt.year, dt.month, dt.day);
    final diff = matchDay.difference(today).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Tomorrow';
    if (diff == -1) return 'Yesterday';
    return DateFormat('EEE d MMM').format(dt);
  }

  static List<DateTime> getDateRange({int before = 15, int after = 15}) {
    final now = DateTime.now();
    return List.generate(
      before + after + 1,
      (i) => now.subtract(Duration(days: before - i)),
    );
  }

  static String dayAbbr(DateTime date) =>
      DateFormat('EEE').format(date).toUpperCase();

  static String formatMonthYear(DateTime date) =>
      DateFormat('MMMM yyyy').format(date);
}
