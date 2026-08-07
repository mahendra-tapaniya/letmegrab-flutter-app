import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../widgets/assignment_card_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<({String title, String subtitle, String routeName})>
    assignments = [
      (
        title: AppStrings.assignment1Title,
        subtitle: AppStrings.assignment1Subtitle,
        routeName: 'animationTask',
      ),
      (
        title: AppStrings.assignment2Title,
        subtitle: AppStrings.assignment2Subtitle,
        routeName: 'animationTask',
      ),
      (
        title: AppStrings.assignment3Title,
        subtitle: AppStrings.assignment3Subtitle,
        routeName: 'animationTask',
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppStrings.homeTitle, style: TextStyle(fontSize: 16.sp)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16.r),
        itemCount: assignments.length,
        separatorBuilder: (context, index) => SizedBox(height: 12.h),
        itemBuilder: (context, index) {
          final item = assignments[index];
          return AssignmentCardWidget(
            title: item.title,
            subtitle: item.subtitle,
            onTap: () => context.pushNamed(item.routeName),
          );
        },
      ),
    );
  }
}
