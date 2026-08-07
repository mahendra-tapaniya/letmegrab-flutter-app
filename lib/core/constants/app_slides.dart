import '../models/onboarding_slide.dart';
import 'app_colors.dart';

class AnimationSlides {
  const AnimationSlides._();

  static const int maxSlides = 5;

  static const List<OnboardingSlide> slides = [
    OnboardingSlide(
      background: AppColors.onboardingGreen,
      questionColor: AppColors.onboardingGreenDark,
      question: 'How much\nof my earnings\ndo I get to keep?',
      answerTitle: '100%.',
      answerBody: 'We charge zero\ncommission on\nyour sales.',
      showSkip: false,
    ),
    OnboardingSlide(
      background: AppColors.onboardingBlue,
      questionColor: AppColors.onboardingBlueDark,
      question: 'Will I get paid\non time,\nand is it safe?',
      answerTitle: 'Always.',
      answerBody: 'Payments are\nsecure and\non-time,\nevery time.',
    ),
    OnboardingSlide(
      background: AppColors.onboardingPurple,
      questionColor: AppColors.onboardingPurpleDark,
      question: 'Can I reach more\ncustomers beyond\nmy area?',
      answerTitle: 'Yes!',
      answerBody: 'We deliver to\n20,000+ pin codes\nacross India.',
    ),
    OnboardingSlide(
      background: AppColors.onboardingOrange,
      questionColor: AppColors.onboardingOrangeDark,
      question: 'What if most of my\nsales happen offline?',
      answerTitle: 'No worries',
      answerBody: 'offline exposure is\npart of the plan.',
    ),
    OnboardingSlide(
      background: AppColors.onboardingRed,
      questionColor: AppColors.onboardingRedDark,
      question: 'How do I minimize\nreturns and losses?',
      answerTitle: 'With us,',
      answerBody: 'you get fewer\nreturns and\nmore profit.',
    ),
  ];
}
