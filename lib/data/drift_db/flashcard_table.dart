import 'package:drift/drift.dart';

const FLASHCARD_CATEGORY_TABLE = "flashcard_category_drift";
const FLASHCARD_TABLE = "flashcard_drift";

/// A set of flashcards.
@DataClassName(FLASHCARD_CATEGORY_TABLE)
class FlashcardCategoryTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(max: 255)();
  DateTimeColumn get createdAt => dateTime()();
}

/// One card. [title] and [explain] may contain `*highlighted*` text.
@DataClassName(FLASHCARD_TABLE)
class FlashcardTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoryId =>
      integer().references(
        FlashcardCategoryTable,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get title => text()();
  TextColumn get explain => text().withDefault(const Constant(''))();

  /// Null until the user marks the card as remembered.
  DateTimeColumn get rememberedAt => dateTime().nullable()();
}
