/// Result of a finished task, as it enters the statistics.
class TaskOutcome {
  const TaskOutcome({
    required this.firstTry,
    required this.solved,
    this.time,
    this.startedAt,
  });

  /// Solved with the very first check.
  final bool firstTry;

  /// Solved at all (false if the solution was revealed).
  final bool solved;

  /// Time until solved; null if not solved.
  final Duration? time;

  /// When the task was shown.
  final DateTime? startedAt;
}

/// Tracks one task: elapsed time, attempts, and how it ended.
///
/// Pure Dart so it can be unit tested; the clock is injectable.
class TaskSession {
  TaskSession({DateTime Function()? clock}) : _clock = clock ?? DateTime.now {
    _start = _clock();
  }

  final DateTime Function() _clock;
  late final DateTime _start;
  DateTime? _end;
  int _wrongAttempts = 0;
  bool _revealed = false;

  bool get isFinished => _end != null;
  bool get revealed => _revealed;
  int get wrongAttempts => _wrongAttempts;
  DateTime get startedAt => _start;

  Duration get elapsed => (_end ?? _clock()).difference(_start);

  /// Records a wrong check. Ignored once finished.
  void wrong() {
    if (!isFinished) _wrongAttempts++;
  }

  /// Records a correct check; returns the outcome once, null afterwards.
  TaskOutcome? correct() {
    if (isFinished) return null;
    _end = _clock();
    return TaskOutcome(
      firstTry: _wrongAttempts == 0,
      solved: true,
      time: elapsed,
      startedAt: _start,
    );
  }

  /// The user gave up and looked at the solution.
  TaskOutcome? reveal() {
    if (isFinished) return null;
    _end = _clock();
    _revealed = true;
    return TaskOutcome(firstTry: false, solved: false, startedAt: _start);
  }
}
