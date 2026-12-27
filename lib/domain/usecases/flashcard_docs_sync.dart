import 'package:aio/core/utils/flashcard_markdown_parser.dart';
import 'package:aio/domain/entities/flashcard.dart';
import 'package:aio/domain/repo_abs/flashcard_repo_abs.dart';
import 'package:aio/domain/usecases/local_usecase.dart';
import 'package:flutter/services.dart';

/// Loads the card sets bundled in `assets/docs/*.md`, one category per file.
///
/// This happens once per database version: after editing the files, raise
/// `AppDatabase.schemaVersion` to have installed apps read them again.
class FlashcardDocsSync {
  FlashcardDocsSync(this._repo, this._local, [AssetBundle? bundle])
    : _bundle = bundle ?? rootBundle;

  static const folder = 'assets/docs/';

  final FlashcardRepo _repo;
  final LocalUseCases _local;
  final AssetBundle _bundle;

  Future<void> sync(int databaseVersion) async {
    if (_local.getFlashcardDocsVersion() == databaseVersion) return;

    final manifest = await AssetManifest.loadFromAssetBundle(_bundle);
    final paths =
        manifest
            .listAssets()
            .where((p) => p.startsWith(folder) && p.endsWith('.md'))
            .toList()
          ..sort();
    if (paths.isEmpty) return;

    final names = <String>[];
    final decks = <String, List<FlashcardDraft>>{};
    for (final path in paths) {
      var name = path.substring(folder.length, path.length - 3).trim();
      if (name.length > 255) name = name.substring(0, 255);
      names.add(name);
      final cards = parseFlashcardMarkdown(
        await _bundle.loadString(path, cache: false),
      );
      // A file without cards is likely a mistake: keep what the app has.
      if (cards.isNotEmpty) decks[name] = cards;
    }

    await _repo.syncDecks(
      decks,
      // Only sets that came from a file can be removed with their file.
      removed: _local.getFlashcardDocsNames().where((n) => !names.contains(n)),
    );
    await _local.savedFlashcardDocs(databaseVersion, names);
  }
}
