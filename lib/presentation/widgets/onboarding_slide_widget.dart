import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/app_colors.dart';
import '../../core/models/onboarding_slide.dart';
import '../state/slide_timeline.dart';
import 'skip_button_widget.dart';
import 'slide_in_right_widget.dart';

class OnboardingSlideWidget extends StatelessWidget {
  final OnboardingSlide onboardingSlide;
  final SlideTimeline slideTimeline;
  final VoidCallback onSkip;

  const OnboardingSlideWidget({
    required this.onboardingSlide,
    required this.slideTimeline,
    required this.onSkip,
    super.key,
  });

  TextStyle _questionStyle(Color color, fontSize) => TextStyle(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w700,
    height: 0,
  );

  TextStyle get _answerTitleStyle => TextStyle(
    color: AppColors.cardBackground,
    fontSize: 40.sp,
    fontWeight: FontWeight.w800,
    height: 0,
  );

  TextStyle get _answerBodyStyle => TextStyle(
    color: AppColors.cardBackground,
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    height: 0,
  );

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: slideTimeline.controller,
      builder: (context, _) {
        final double question = slideTimeline.questionIn.value;
        final double answer = slideTimeline.answerIn.value;

        return Container(
          color: onboardingSlide.background,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              24.w,
              MediaQuery.of(context).padding.top + 12.h,
              24.w,
              24.h,
            ),
            child: Column(
              children: [
                if (onboardingSlide.showSkip)
                  Align(
                    alignment: Alignment.topRight,
                    child: SkipButtonWidget(onTap: onSkip),
                  ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SlideInRightWidget(
                        progress: question,
                        child: Text(
                          onboardingSlide.question,
                          style: _questionStyle(
                            Color.lerp(
                              AppColors.cardBackground,
                              onboardingSlide.questionColor,
                              answer,
                            )!,
                            lerpDouble(30, 26.0, answer)!.sp,
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h * answer),
                      SizeTransition(
                        axis: Axis.vertical,
                        sizeFactor: slideTimeline.answerIn,
                        child: SlideInRightWidget(
                          progress: answer,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                onboardingSlide.answerTitle,
                                style: _answerTitleStyle,
                              ),
                              SizedBox(height: 10.h),
                              Text(
                                onboardingSlide.answerBody,
                                style: _answerBodyStyle,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
