import 'package:aio/data/drift_db/database.dart';
import 'package:aio/data/repo_impl/transcript_repo_impl.dart';
import 'package:aio/domain/entities/transcript_record.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TranscriptRepoImpl repo;

  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = TranscriptRepoImpl(db);
  });

  tearDown(() => db.close());

  TranscriptRecord record(String name, DateTime at, int lineCount) =>
      TranscriptRecord(
        name: name,
        createdAt: at,
        duration: const Duration(minutes: 3, seconds: 7),
        languageA: 'vi',
        languageB: 'ko',
        lines: [
          for (var i = 0; i < lineCount; i++)
            TranscriptLine(
              speaker: '${i % 2 + 1}',
              language: i.isEven ? 'vi' : 'ko',
              original: 'line $i',
              translation: 'dịch $i',
            ),
        ],
      );

  test('save then read header and lines in order', () async {
    final id = await repo.save(record('A', DateTime(2026, 11, 12, 9), 3));

    final all = await repo.getAll();
    expect(all, hasLength(1));
    expect(all.first.id, id);
    expect(all.first.name, 'A');
    expect(all.first.duration, const Duration(minutes: 3, seconds: 7));
    expect(all.first.languageA, 'vi');
    expect(all.first.languageB, 'ko');
    expect(all.first.lines, isEmpty, reason: 'list reads headers only');

    final lines = await repo.getLines(id);
    expect(lines.map((e) => e.original), ['line 0', 'line 1', 'line 2']);
    expect(lines[1].speaker, '2');
    expect(lines[1].language, 'ko');
    expect(lines[1].translation, 'dịch 1');
  });

  test('getAll is newest first', () async {
    await repo.save(record('old', DateTime(2026, 1, 1), 1));
    await repo.save(record('new', DateTime(2026, 6, 1), 1));
    final names = (await repo.getAll()).map((e) => e.name);
    expect(names, ['new', 'old']);
  });

  test('delete removes the transcript and cascades to its lines', () async {
    final keep = await repo.save(record('keep', DateTime(2026, 1, 1), 2));
    final drop = await repo.save(record('drop', DateTime(2026, 1, 2), 4));

    await repo.delete(drop);

    expect((await repo.getAll()).map((e) => e.id), [keep]);
    expect(await repo.getLines(drop), isEmpty);
    expect(await repo.getLines(keep), hasLength(2));
    final lineCount = await db.transcriptLineTable.count().getSingle();
    expect(lineCount, 2);
  });
}
