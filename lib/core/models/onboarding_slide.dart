import 'package:flutter/material.dart';

class OnboardingSlide {
  const OnboardingSlide({
    required this.background,
    required this.questionColor,
    required this.question,
    required this.answerTitle,
    required this.answerBody,
    this.showSkip = true,
  });

  final Color background;
  final Color questionColor;
  final String question;
  final String answerTitle;
  final String answerBody;
  final bool showSkip;
}
