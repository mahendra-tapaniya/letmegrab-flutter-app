import 'package:flutter/animation.dart';

class AppTimings {
  const AppTimings._();

  static const int blankScreenDelayMs = 300;
  static const int qusStepMs = 500;
  static const int ansDelayMs = 300;
  static const int holdScreenMs = 2000;
  static const int shiftMs = 700;

  static const int timelineMs = blankScreenDelayMs + qusStepMs + ansDelayMs + qusStepMs;

  static const Interval questionInterval = Interval(
    blankScreenDelayMs / timelineMs,
    (blankScreenDelayMs + qusStepMs) / timelineMs,
    curve: Curves.easeInOut,
  );

  static const Interval answerInterval = Interval(
    (blankScreenDelayMs + qusStepMs + ansDelayMs) / timelineMs,
    1.0,
    curve: Curves.easeInOut,
  );
}
