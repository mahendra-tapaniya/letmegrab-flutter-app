import 'package:flutter/animation.dart';

import '../../core/constants/app_timings.dart';

class SlideTimeline {
  late final AnimationController controller;
  late final CurvedAnimation questionIn;
  late final CurvedAnimation answerIn;

  SlideTimeline({required TickerProvider vsync}) {
    controller = AnimationController(
      vsync: vsync,
      duration: Duration(milliseconds: AppTimings.timelineMs.round()),
    );
    questionIn = CurvedAnimation(
      parent: controller,
      curve: AppTimings.questionInterval,
    );
    answerIn = CurvedAnimation(
      parent: controller,
      curve: AppTimings.answerInterval,
    );
  }

  void play() => controller.forward(from: 0);

  void reset() => controller.reset();

  void dispose() {
    questionIn.dispose();
    answerIn.dispose();
    controller.dispose();
  }
}
