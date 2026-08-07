import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

class SkipButtonWidget extends StatelessWidget {
  final VoidCallback onTap;

  const SkipButtonWidget({required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: AppColors.cardBackground.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Text(
          AppStrings.skip,
          style: TextStyle(
            color: AppColors.cardBackground,
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }
}
