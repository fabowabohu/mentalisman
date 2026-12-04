import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:mentalisman/src/results/database.dart';

/// In-memory database; streams close synchronously so widget tests do not
/// end with pending timers.
AppDatabase testDatabase() => AppDatabase(
  DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true),
);
