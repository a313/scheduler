import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aio/core/utils/util.dart';

class SettingCell extends StatelessWidget {
  const SettingCell({
    super.key,
    this.prefix,
    required this.label,
    this.content,
    this.onTap,
    this.suffix,
  });
  final Widget? prefix;
  final String label;
  final String? content;
  final Function()? onTap;
  final Widget? suffix;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padSymHor16Ver12,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.translucent,
        child: Row(
          children: [
            if (prefix != null)
              (context.isLightMode
                      ? prefix!
                      // The SVG icons are drawn in a dark color.
                      : ColorFiltered(
                          colorFilter: context.neutral800.filterSrcIn,
                          child: prefix))
                  .paddingOnly(right: 12.0),
            Expanded(child: Text(label)),
            if (content != null) Text(content!),
            suffix ??
                Icon(
                  Icons.keyboard_arrow_right,
                  color: context.neutral800,
                ),
          ],
        ),
      ),
    );
  }
}
