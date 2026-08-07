import 'dart:async';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_slides.dart';
import '../../core/constants/app_timings.dart';
import '../../core/models/onboarding_slide.dart';
import '../state/slide_timeline.dart';
import '../widgets/onboarding_slide_widget.dart';

class AnimationTaskScreen extends StatefulWidget {
  const AnimationTaskScreen({super.key});

  @override
  State<AnimationTaskScreen> createState() => _AnimationTaskScreenState();
}

class _AnimationTaskScreenState extends State<AnimationTaskScreen>
    with TickerProviderStateMixin {
  int _current = 0;
  Timer? _holdTimer;

  final CarouselSliderController _carouselController =
      CarouselSliderController();

  late final List<OnboardingSlide> _slides = AnimationSlides.slides
      .take(AnimationSlides.maxSlides)
      .toList();

  late final List<SlideTimeline> _timelines = [
    for (int i = 0; i < _slides.length; i++) SlideTimeline(vsync: this),
  ];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < _timelines.length; i++) {
      _timelines[i].controller.addStatusListener((status) {
        if (status == AnimationStatus.completed && i == _current) {
          _scheduleNext();
        }
      });
    }
    _timelines[_current].play();
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    for (final timeline in _timelines) {
      timeline.dispose();
    }
    super.dispose();
  }

  void _scheduleNext() {
    _holdTimer?.cancel();
    _holdTimer = Timer(
      const Duration(milliseconds: AppTimings.holdScreenMs),
      () => _carouselController.nextPage(
        duration: const Duration(milliseconds: AppTimings.shiftMs),
        curve: Curves.easeInOut,
      ),
    );
  }

  void _onPageChanged(int index, CarouselPageChangedReason reason) {
    _holdTimer?.cancel();
    if (index == _current) return;
    _timelines[_current].reset();
    setState(() => _current = index);
    _timelines[index].play();
  }

  void _skip() {
    debugPrint('Skip Button Click');
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: _slides[_current].background,
        body: CarouselSlider(
          carouselController: _carouselController,
          options: CarouselOptions(
            height: MediaQuery.of(context).size.height,
            scrollDirection: Axis.vertical,
            viewportFraction: 1.0,
            enableInfiniteScroll: true,
            autoPlay: false,
            onPageChanged: _onPageChanged,
          ),
          items: [
            for (int i = 0; i < _slides.length; i++)
              OnboardingSlideWidget(
                onboardingSlide: _slides[i],
                slideTimeline: _timelines[i],
                onSkip: _skip,
              ),
          ],
        ),
      ),
    );
  }
}
