import 'package:flutter/material.dart';

/// Dark theme için özel route - beyaz flash'ı önler
class DarkPageRoute<T> extends PageRouteBuilder<T> {
  DarkPageRoute({
    required WidgetBuilder builder,
    super.settings,
  }) : super(
          pageBuilder: (context, animation, secondaryAnimation) => builder(context),
          transitionDuration: const Duration(milliseconds: 200),
          reverseTransitionDuration: const Duration(milliseconds: 200),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            // Dark theme için fade transition - beyaz flash yok
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          opaque: true,
          barrierColor: const Color(0xFF212121), // Dark background
        );
}

