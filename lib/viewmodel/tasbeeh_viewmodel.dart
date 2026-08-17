import 'package:flutter/foundation.dart';
import '../model/tasbeeh_repository.dart';

class TasbeehViewModel extends ChangeNotifier {
  final TasbeehRepository repository;

  TasbeehViewModel({required this.repository});

  static const int target = 33;

  int _count = 0;
  DateTime? _startTime;
  Duration _elapsedBeforePause = Duration.zero;
  bool _isPaused = false;
  int _streak = 0;
  int _bestStreak = 0;
  DateTime? _lastActiveDate;

  int get count => _count;
  DateTime? get startTime => _startTime;
  bool get isPaused => _isPaused;
  int get streak => _streak;
  int get bestStreak => _bestStreak;

  Duration get elapsed {
    if (_startTime == null) return _elapsedBeforePause;
    return _elapsedBeforePause + DateTime.now().difference(_startTime!);
  }

  double get progress {
    if (target == 0) return 0;
    return (_count % target) / target;
  }

  int get cycleCount => _count % target;

  Future<void> load() async {
    _count = repository.loadCount();
    _startTime = repository.loadStartTime();
    _elapsedBeforePause = Duration.zero;
    _isPaused = false;
    _streak = repository.loadStreak();
    _bestStreak = repository.loadBestStreak();
    _lastActiveDate = repository.loadLastActiveDate();
    notifyListeners();
  }

  void increment() {
    if (_isPaused) {
      _isPaused = false;
      _startTime = DateTime.now();
      repository.saveStartTime(_startTime);
    }
    if (_startTime == null) {
      _startTime = DateTime.now();
      repository.saveStartTime(_startTime);
    }
    _count += 1;
    repository.saveCount(_count);
    _updateStreak();
    notifyListeners();
  }

  void reset() {
    _count = 0;
    _startTime = null;
    _elapsedBeforePause = Duration.zero;
    _isPaused = false;
    repository.saveCount(_count);
    repository.saveStartTime(null);
    notifyListeners();
  }

  void resetCount() {
    _count = 0;
    repository.saveCount(_count);
    notifyListeners();
  }

  void togglePause() {
    if (_isPaused) {
      _isPaused = false;
      _startTime = DateTime.now();
      repository.saveStartTime(_startTime);
      notifyListeners();
      return;
    }
    pause();
  }

  void pause() {
    if (_isPaused) return;
    if (_startTime != null) {
      _elapsedBeforePause += DateTime.now().difference(_startTime!);
    }
    _startTime = null;
    _isPaused = true;
    repository.saveStartTime(null);
    notifyListeners();
  }

  void pauseIfRunning() {
    if (_startTime == null || _isPaused) return;
    pause();
  }

  void resetTime() {
    _elapsedBeforePause = Duration.zero;
    _isPaused = true;
    _startTime = null;
    repository.saveStartTime(null);
    notifyListeners();
  }

  void _updateStreak() {
    final DateTime today = _dateOnly(DateTime.now());
    final DateTime? last =
        _lastActiveDate == null ? null : _dateOnly(_lastActiveDate!);

    if (last == null) {
      _streak = 1;
    } else {
      final int diff = today.difference(last).inDays;
      if (diff == 0) {
        // Same day, no streak change.
      } else if (diff == 1) {
        _streak += 1;
      } else {
        _streak = 1;
      }
    }

    _lastActiveDate = today;
    if (_streak > _bestStreak) {
      _bestStreak = _streak;
    }

    repository.saveStreak(_streak);
    repository.saveBestStreak(_bestStreak);
    repository.saveLastActiveDate(_lastActiveDate);
  }

  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
}
