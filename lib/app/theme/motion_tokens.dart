import 'package:flutter/animation.dart';

class MotionTokens {
  const MotionTokens._();

  static const Duration quick = Duration(milliseconds: 160);
  static const Duration regular = Duration(milliseconds: 240);
  static const Duration slow = Duration(milliseconds: 360);
  static const Duration sheet = Duration(milliseconds: 320);

  static const Curve standardCurve = Curves.easeOutCubic;
  static const Curve emphasizedCurve = Curves.easeOutQuart;
  static const Curve entranceCurve = Curves.easeOutExpo;

  static const Offset pageEntranceOffset = Offset(0.03, 0);
  static const Offset sheetEntranceOffset = Offset(0, 0.04);
}
