/// Tracks interview time on the client between server saves.
///
/// The server stores `elapsedSeconds`. While the interview is running, this
/// clock adds the wall-clock time since the last sync; while it is paused or
/// finished it does not move.
class InterviewClock {
  int _base = 0;
  DateTime _syncedAt = DateTime.now();
  bool _running = false;
  final DateTime Function() _now;

  InterviewClock({DateTime Function()? now}) : _now = now ?? DateTime.now;

  void sync(int serverElapsedSeconds, {required bool running}) {
    _base = serverElapsedSeconds;
    _syncedAt = _now();
    _running = running;
  }

  int get elapsed =>
      _base + (_running ? _now().difference(_syncedAt).inSeconds : 0);
}

/// 75 -> "1:15", 3725 -> "1:02:05".
String formatClock(int seconds) {
  final s = seconds < 0 ? 0 : seconds;
  final h = s ~/ 3600;
  final m = (s % 3600) ~/ 60;
  final sec = s % 60;
  String two(int n) => n.toString().padLeft(2, '0');
  return h > 0 ? '$h:${two(m)}:${two(sec)}' : '$m:${two(sec)}';
}
