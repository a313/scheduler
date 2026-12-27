import 'package:aio/domain/entities/flashcard.dart';

/// `No.12 Title`
final _noStart = RegExp(
  r'^(?:#{1,6}[ \t]+)?No\.[ \t]*(\d+)[.:)]?[ \t]+(\S.*)$',
  caseSensitive: false,
);

/// `12. Title`
final _plainStart = RegExp(r'^(?:#{1,6}[ \t]+)?(\d+)\\?\.[ \t]+(\S.*)$');
final _rule = RegExp(r'^[ \t]*(?:-{3,}|\*{3,}|_{3,})[ \t]*$');

/// Cards highlight `*text*`, so Markdown bold is turned into that.
final _bold = RegExp(r'\*\*(?=\S)([^*\n]+?)(?<=\S)\*\*');

/// Reads a Markdown file of cards:
///
/// ```
/// No.1 Title
///
/// Explain, any number of lines.
///
/// No.2 Title
/// ```
///
/// The number identifies the card. Every `No.` line starts one, in any order.
/// A file without them may use `1. Title` instead; there a card must follow a
/// blank line and have a bigger number than the one before, so that numbered
/// lists inside explanations are not taken for cards. Text before the first
/// card is ignored.
List<FlashcardDraft> parseFlashcardMarkdown(String source) {
  final lines = source.replaceAll('\r\n', '\n').split('\n');
  final plain = !lines.any(_noStart.hasMatch);
  final start = plain ? _plainStart : _noStart;

  final blocks = <(int, List<String>)>[];
  var previousBlank = true;
  for (final line in lines) {
    final match = !plain || previousBlank ? start.firstMatch(line) : null;
    final number = match == null ? null : int.parse(match[1]!);
    if (number != null &&
        (!plain || blocks.isEmpty || number > blocks.last.$1)) {
      blocks.add((number, [match![2]!]));
    } else if (blocks.isNotEmpty) {
      blocks.last.$2.add(line);
    }
    previousBlank = line.trim().isEmpty;
  }

  final used = <int>{};
  return [
    for (final (number, lines) in blocks)
      _card(number, lines, used.add(number)),
  ];
}

FlashcardDraft _card(int number, List<String> lines, bool firstWithNumber) {
  // The title ends at the first blank line.
  var end = lines.indexWhere((line) => line.trim().isEmpty);
  if (end < 0) end = lines.length;
  return FlashcardDraft(
    number: firstWithNumber ? number : null,
    title: _clean(lines.sublist(0, end)),
    explain: _clean(lines.sublist(end)),
  );
}

String _clean(List<String> lines) {
  final result = lines.map((line) => line.trimRight()).toList();
  while (result.isNotEmpty &&
      (result.last.isEmpty || _rule.hasMatch(result.last))) {
    result.removeLast();
  }
  while (result.isNotEmpty && result.first.isEmpty) {
    result.removeAt(0);
  }
  return result.join('\n').replaceAllMapped(_bold, (m) => '*${m[1]}*');
}
