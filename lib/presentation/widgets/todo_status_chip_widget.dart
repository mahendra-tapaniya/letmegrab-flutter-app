import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../domain/entities/todo_data_entity.dart';

class TodoStatusChipWidget extends StatelessWidget {
  final TodoStatusEnum todoStatusEnum;

  const TodoStatusChipWidget({super.key, required this.todoStatusEnum});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color textColor;
    String text;

    switch (todoStatusEnum) {
      case TodoStatusEnum.todo:
        bg = AppColors.statusTodoBg;
        textColor = AppColors.statusTodoText;
        text = AppStrings.statusTodo;
        break;
      case TodoStatusEnum.inProgress:
        bg = AppColors.statusInProgressBg;
        textColor = AppColors.statusInProgressText;
        text = AppStrings.statusInProgress;
        break;
      case TodoStatusEnum.done:
        bg = AppColors.statusDoneBg;
        textColor = AppColors.statusDoneText;
        text = AppStrings.statusDone;
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }
}
