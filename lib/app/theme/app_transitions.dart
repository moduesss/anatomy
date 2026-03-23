import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'motion_tokens.dart';

class AppTransitions {
  const AppTransitions._();

  static CustomTransitionPage<void> buildPage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      transitionDuration: MotionTokens.slow,
      reverseTransitionDuration: MotionTokens.regular,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return _fadeSlideTransition(
          animation: animation,
          begin: MotionTokens.pageEntranceOffset,
          child: child,
        );
      },
    );
  }

  static Widget modalTransition({
    required Animation<double> animation,
    required Widget child,
  }) {
    return _fadeSlideTransition(
      animation: animation,
      begin: MotionTokens.sheetEntranceOffset,
      child: child,
    );
  }

  static Widget _fadeSlideTransition({
    required Animation<double> animation,
    required Offset begin,
    required Widget child,
  }) {
    final slideAnimation = Tween<Offset>(begin: begin, end: Offset.zero)
        .animate(
          CurvedAnimation(parent: animation, curve: MotionTokens.entranceCurve),
        );

    final fadeAnimation = CurvedAnimation(
      parent: animation,
      curve: MotionTokens.standardCurve,
    );

    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(position: slideAnimation, child: child),
    );
  }
}
