import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'reminder_table.dart';
import 'schedule_table.dart';
import 'transcript_table.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [ReminderTable, ScheduleTable, TranscriptTable, TranscriptLineTable],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'db_drift'));

  /// For tests, e.g. `AppDatabase.forTesting(NativeDatabase.memory())`.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(transcriptTable);
        await m.createTable(transcriptLineTable);
      }
    },
    // Needed for ON DELETE CASCADE on transcript lines.
    beforeOpen: (details) => customStatement('PRAGMA foreign_keys = ON'),
  );
}
