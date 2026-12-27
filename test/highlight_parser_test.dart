import 'package:aio/core/utils/highlight_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  List<String> highlighted(String source) => [
    for (final s in parseHighlight(source))
      if (s.highlighted) s.text,
  ];
  String plain(String source) =>
      parseHighlight(source).map((s) => s.text).join();

  test('splits text around markers', () {
    expect(parseHighlight('a *503 Service Unavailable* error'), [
      (text: 'a ', highlighted: false),
      (text: '503 Service Unavailable', highlighted: true),
      (text: ' error', highlighted: false),
    ]);
  });

  test('handles several markers, at both ends and of one character', () {
    expect(highlighted('*Automatically retry* up to *5* times *now*'), [
      'Automatically retry',
      '5',
      'now',
    ]);
  });

  test('keeps a lone or spaced asterisk as typed', () {
    for (final source in ['a * b * c', 'footnote*', '* item', '**']) {
      expect(highlighted(source), isEmpty, reason: source);
      expect(plain(source), source);
    }
  });

  test('empty text has no segments', () {
    expect(parseHighlight(''), isEmpty);
  });
}
