abstract final class MatchUtils {
  static bool isLive(String status) =>
      status == 'LIVE' || status == 'HALFTIME';

  static bool isFinished(String status) => status == 'FINISHED';

  static bool isScheduled(String status) =>
      status == 'SCHEDULED' ||
      status == 'POSTPONED' ||
      status == 'CANCELLED';

  static String formatScore(int? score) => score?.toString() ?? '-';

  static String formatMinute(int? minute, String status) {
    if (status == 'HALFTIME') return 'HT';
    if (status == 'FINISHED') return 'FT';
    if (minute != null && isLive(status)) return "$minute'";
    return '';
  }
}
