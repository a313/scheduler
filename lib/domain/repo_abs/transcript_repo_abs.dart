import '../entities/transcript_record.dart';

abstract class TranscriptRepo {
  /// All saved transcripts (without lines), newest first.
  Future<List<TranscriptRecord>> getAll();

  /// Lines of one transcript, in spoken order.
  Future<List<TranscriptLine>> getLines(int transcriptId);

  /// Inserts the transcript with its lines. Returns the new id.
  Future<int> save(TranscriptRecord record);

  Future<void> delete(int id);
}
