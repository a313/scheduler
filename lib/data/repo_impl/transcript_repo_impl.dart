import 'package:aio/data/drift_db/database.dart';
import 'package:aio/domain/entities/transcript_record.dart';
import 'package:aio/domain/entities/translate_language.dart';
import 'package:aio/domain/repo_abs/transcript_repo_abs.dart';
import 'package:drift/drift.dart';

/// Stores transcripts in the drift tables `transcript_drift` and
/// `transcript_line_drift`.
class TranscriptRepoImpl extends TranscriptRepo {
  TranscriptRepoImpl(this._db);

  final AppDatabase _db;

  @override
  Future<List<TranscriptRecord>> getAll() async {
    final rows =
        await (_db.select(_db.transcriptTable)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
    return rows
        .map(
          (r) => TranscriptRecord(
            id: r.id,
            name: r.name,
            createdAt: r.createdAt,
            duration: Duration(milliseconds: r.durationMs),
            config: TranslateConfig(
              TranslateMode.of(r.mode),
              // v2 rows were filled by the v3 migration.
              r.languages.isEmpty ? const [] : r.languages.split(','),
            ),
          ),
        )
        .toList();
  }

  @override
  Future<List<TranscriptLine>> getLines(int transcriptId) async {
    final rows =
        await (_db.select(_db.transcriptLineTable)
              ..where((t) => t.transcriptId.equals(transcriptId))
              ..orderBy([(t) => OrderingTerm.asc(t.position)]))
            .get();
    return rows
        .map(
          (r) => TranscriptLine(
            speaker: r.speaker,
            language: r.language,
            original: r.original,
            translation: r.translation,
          ),
        )
        .toList();
  }

  @override
  Future<int> save(TranscriptRecord record) {
    final langs = record.config.languages;
    return _db.transaction(() async {
      final id = await _db
          .into(_db.transcriptTable)
          .insert(
            TranscriptTableCompanion.insert(
              name: record.name,
              createdAt: record.createdAt,
              durationMs: Value(record.duration.inMilliseconds),
              languageA: langs.isNotEmpty ? langs[0] : '',
              languageB: langs.length > 1 ? langs[1] : '',
              mode: Value(record.config.mode.value),
              languages: Value(langs.join(',')),
            ),
          );
      await _db.batch((b) {
        b.insertAll(_db.transcriptLineTable, [
          for (var i = 0; i < record.lines.length; i++)
            TranscriptLineTableCompanion.insert(
              transcriptId: id,
              position: i,
              speaker: Value(record.lines[i].speaker),
              language: Value(record.lines[i].language),
              original: record.lines[i].original,
              translation: Value(record.lines[i].translation),
            ),
        ]);
      });
      return id;
    });
  }

  @override
  Future<void> delete(int id) {
    // Lines are removed by ON DELETE CASCADE.
    return (_db.delete(_db.transcriptTable)
      ..where((t) => t.id.equals(id))).go();
  }
}
