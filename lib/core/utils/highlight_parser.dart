/// A run of text, highlighted or not.
typedef TextSegment = ({String text, bool highlighted});

/// `*text*`, where the text neither starts nor ends with a space.
final _marker = RegExp(r'\*([^*\s](?:[^*]*[^*\s])?)\*');

/// Splits [source] on `*highlighted*` markers. A `*` without a partner, or
/// with a space on its inner side (as in `a * b * c`), is kept as typed.
List<TextSegment> parseHighlight(String source) {
  final segments = <TextSegment>[];
  var end = 0;
  for (final match in _marker.allMatches(source)) {
    if (match.start > end) {
      segments.add((
        text: source.substring(end, match.start),
        highlighted: false,
      ));
    }
    segments.add((text: match[1]!, highlighted: true));
    end = match.end;
  }
  if (end < source.length) {
    segments.add((text: source.substring(end), highlighted: false));
  }
  return segments;
}
