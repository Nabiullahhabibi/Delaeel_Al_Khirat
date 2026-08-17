import 'package:shared_preferences/shared_preferences.dart';

class TasbeehRepository {
  static const String _countKey = 'tasbeeh_count';
  static const String _startTimeKey = 'tasbeeh_start_time';
  static const String _streakKey = 'tasbeeh_streak';
  static const String _bestStreakKey = 'tasbeeh_best_streak';
  static const String _lastActiveDateKey = 'tasbeeh_last_active_date';

  final SharedPreferences prefs;

  TasbeehRepository({required this.prefs});

  int loadCount() => prefs.getInt(_countKey) ?? 0;

  Future<void> saveCount(int count) async {
    await prefs.setInt(_countKey, count);
  }

  DateTime? loadStartTime() {
    final int? millis = prefs.getInt(_startTimeKey);
    return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  Future<void> saveStartTime(DateTime? time) async {
    if (time == null) {
      await prefs.remove(_startTimeKey);
      return;
    }
    await prefs.setInt(_startTimeKey, time.millisecondsSinceEpoch);
  }

  int loadStreak() => prefs.getInt(_streakKey) ?? 0;

  Future<void> saveStreak(int streak) async {
    await prefs.setInt(_streakKey, streak);
  }

  int loadBestStreak() => prefs.getInt(_bestStreakKey) ?? 0;

  Future<void> saveBestStreak(int streak) async {
    await prefs.setInt(_bestStreakKey, streak);
  }

  DateTime? loadLastActiveDate() {
    final String? value = prefs.getString(_lastActiveDateKey);
    return value == null ? null : DateTime.tryParse(value);
  }

  Future<void> saveLastActiveDate(DateTime? date) async {
    if (date == null) {
      await prefs.remove(_lastActiveDateKey);
      return;
    }
    await prefs.setString(_lastActiveDateKey, date.toIso8601String());
  }
}
