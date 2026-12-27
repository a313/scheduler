import 'package:aio/core/utils/highlight_parser.dart';
import 'package:aio/core/utils/util.dart';
import 'package:flutter/material.dart';

/// Text whose `*marked*` parts are drawn in the highlight color.
class HighlightText extends StatelessWidget {
  const HighlightText(this.text, {super.key, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final highlighted = TextStyle(
      color: context.highlight,
      fontWeight: FontWeight.w700,
    );
    return Text.rich(
      TextSpan(
        children: [
          for (final segment in parseHighlight(text))
            TextSpan(
              text: segment.text,
              style: segment.highlighted ? highlighted : null,
            ),
        ],
      ),
      style: style,
    );
  }
}
