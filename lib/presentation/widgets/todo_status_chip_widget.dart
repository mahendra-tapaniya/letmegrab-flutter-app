import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../domain/entities/todo_entity.dart';

class TodoStatusChipWidget extends StatelessWidget {
  final TodoStatus status;

  const TodoStatusChipWidget({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color textColor;
    String text;

    switch (status) {
      case TodoStatus.todo:
        bg = AppColors.statusTodoBg;
        textColor = AppColors.statusTodoText;
        text = AppStrings.statusTodo;
        break;
      case TodoStatus.inProgress:
        bg = AppColors.statusInProgressBg;
        textColor = AppColors.statusInProgressText;
        text = AppStrings.statusInProgress;
        break;
      case TodoStatus.done:
        bg = AppColors.statusDoneBg;
        textColor = AppColors.statusDoneText;
        text = AppStrings.statusDone;
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }
}
