import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/app_colors.dart';
import '../../domain/entities/todo_data_entity.dart';
import 'todo_status_chip_widget.dart';

class TodoItemWidget extends StatelessWidget {
  final TodoDataEntity todoDataEntity;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const TodoItemWidget({
    super.key,
    required this.todoDataEntity,
    required this.onTap,
    required this.onDelete,
  });

  String _formatTime(int totalSecs) {
    final mins = totalSecs ~/ 60;
    final secs = totalSecs % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final remaining =
        todoDataEntity.targetDurationSec - todoDataEntity.elapsedSec;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Colors.black12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    todoDataEntity.title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                TodoStatusChipWidget(todoStatusEnum: todoDataEntity.status),
              ],
            ),
            SizedBox(height: 6.h),
            Text(
              todoDataEntity.description.isEmpty
                  ? 'No description'
                  : todoDataEntity.description,
              style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 8.h),
            Divider(color: AppColors.dividerColor, height: 1),
            Row(
              children: [
                Icon(
                  Icons.timer_outlined,
                  size: 20.sp,
                  color: todoDataEntity.isTodoRunning
                      ? AppColors.secondary
                      : AppColors.textSecondary,
                ),
                SizedBox(width: 4.w),
                Text(
                  'Time Left: ${_formatTime(remaining > 0 ? remaining : 0)}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: todoDataEntity.isTodoRunning
                        ? AppColors.secondary
                        : AppColors.textSecondary,
                  ),
                ),
                Spacer(),
                IconButton(
                  icon: const Icon(Icons.delete_outline_rounded),
                  color: AppColors.deleteRed,
                  tooltip: '',
                  onPressed: onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
