import 'package:flutter/material.dart';

import '../core/utils/util.dart';

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Center(
        child: Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
                color: context.isLightMode ? Colors.white : context.neutral300,
                borderRadius: borRad08),
            child: CircularProgressIndicator(
              color: context.isLightMode
                  ? const Color(0xFF102693)
                  : context.primaryDark,
            )),
      ),
    );
  }
}
