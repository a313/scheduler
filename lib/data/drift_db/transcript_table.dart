import 'package:drift/drift.dart';

const TRANSCRIPT_TABLE = "transcript_drift";
const TRANSCRIPT_LINE_TABLE = "transcript_line_drift";

/// A saved live translation session.
@DataClassName(TRANSCRIPT_TABLE)
class TranscriptTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(max: 255)();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get durationMs => integer().withDefault(const Constant(0))();
  /// Legacy (v2): the two-way pair. Still filled with the first 2 languages.
  TextColumn get languageA => text().withLength(max: 16)();
  TextColumn get languageB => text().withLength(max: 16)();

  /// `TranslateMode.value`. v2 rows were all two-way.
  TextColumn get mode => text().withDefault(const Constant('two_way'))();

  /// Comma-separated language codes, see `TranslateConfig.languages`.
  TextColumn get languages => text().withDefault(const Constant(''))();
}

/// One sentence of a transcript, in spoken order ([position]).
@DataClassName(TRANSCRIPT_LINE_TABLE)
class TranscriptLineTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get transcriptId =>
      integer().references(TranscriptTable, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  TextColumn get speaker => text().nullable()();
  TextColumn get language => text().nullable()();
  TextColumn get original => text()();
  TextColumn get translation => text().withDefault(const Constant(''))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {transcriptId, position},
  ];
}
