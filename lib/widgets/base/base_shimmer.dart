import 'package:aio/core/utils/util.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class BaseShimmer extends StatelessWidget {
  const BaseShimmer({
    super.key,
    required this.child,
    this.baseColor,
    this.highlightColor,
  });

  final Widget child;
  final Color? baseColor;
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: baseColor ??
          (context.isLightMode ? const Color(0xffECEAEC) : context.neutral300),
      highlightColor: highlightColor ??
          (context.isLightMode ? const Color(0xffE3E1E3) : context.neutral400),
      child: child,
    );
  }
}
