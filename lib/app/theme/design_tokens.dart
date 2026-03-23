import 'package:flutter/material.dart';

class DesignTokens {
  const DesignTokens._();

  static const double screenHorizontalPadding = 20;
  static const double screenTopPadding = 16;
  static const double screenBottomPadding = 28;
  static const double contentMaxWidth = 720;

  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double space40 = 40;

  static const double borderThin = 1;
  static const double radius16 = 16;
  static const double radius20 = 20;
  static const double radius24 = 24;
  static const double radius28 = 28;
  static const double radius32 = 32;
  static const double radius40 = 40;

  static const double blurSoft = 14;
  static const double blurMedium = 22;
  static const double blurStrong = 30;
  static const double navBarBlur = 26;

  static const double surfaceOpacityStrong = 0.78;
  static const double surfaceOpacityMedium = 0.58;
  static const double pressedScale = 0.98;
  static const double pressedScaleSoft = 0.992;

  static const EdgeInsets screenPadding = EdgeInsets.fromLTRB(
    screenHorizontalPadding,
    screenTopPadding,
    screenHorizontalPadding,
    screenBottomPadding,
  );

  static const BorderRadius panelRadius = BorderRadius.all(
    Radius.circular(radius28),
  );

  static const BorderRadius controlRadius = BorderRadius.all(
    Radius.circular(radius20),
  );

  static const BorderRadius pillRadius = BorderRadius.all(
    Radius.circular(radius40),
  );
}
