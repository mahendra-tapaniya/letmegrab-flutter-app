import 'package:app/core/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../widgets/assignment_card_widget.dart';
import '../widgets/custom_app_bar_widget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<({String title, String subtitle, String routeName})>
    assignments = [
      (
        title: AppStrings.assignment1Title,
        subtitle: AppStrings.assignment1Subtitle,
        routeName: AppRoutes.animationTaskName,
      ),
      (
        title: AppStrings.assignment2Title,
        subtitle: AppStrings.assignment2Subtitle,
        routeName: AppRoutes.dartTaskName,
      ),
      (
        title: AppStrings.assignment3Title,
        subtitle: AppStrings.assignment3Subtitle,
        routeName: AppRoutes.todoListName,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBarWidget(
        title: AppStrings.homeTitle,
        showBackButton: false,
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
