import 'package:flutter/animation.dart';

class AppTimings {
  const AppTimings._();

  static const int blankDelayMs = 300;
  static const int stepMs = 500;
  static const int answerDelayMs = 300;
  static const int holdMs = 2000;
  static const int shiftMs = 700;

  static const int timelineMs = blankDelayMs + stepMs + answerDelayMs + stepMs;

  static const Interval questionInterval = Interval(
    blankDelayMs / timelineMs,
    (blankDelayMs + stepMs) / timelineMs,
    curve: Curves.easeInOut,
  );

  static const Interval answerInterval = Interval(
    (blankDelayMs + stepMs + answerDelayMs) / timelineMs,
    1.0,
    curve: Curves.easeInOut,
  );
}
