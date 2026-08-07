import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/services/service_locator.dart';
import '../../domain/entities/todo_data_entity.dart';
import '../state/todo_provider.dart';
import '../widgets/custom_app_bar_widget.dart';
import '../widgets/todo_form_bottom_sheet.dart';
import '../widgets/todo_status_chip_widget.dart';

class TodoDetailsPage extends StatelessWidget {
  final String todoId;

  const TodoDetailsPage({super.key, required this.todoId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TodoProvider>.value(
      value: getIt<TodoProvider>()..loadTodo(),
      child: _TodoDetailsScopeView(todoId: todoId),
    );
  }
}

class _TodoDetailsScopeView extends StatelessWidget {
  final String todoId;

  const _TodoDetailsScopeView({required this.todoId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBarWidget(
        title: AppStrings.todoDetailsTitle,
        showBackButton: true,
      ),
      body: Consumer<TodoProvider>(
        builder: (context, provider, child) {
          final TodoDataEntity? todoDataEntity = provider.getTodoById(todoId);

          if (todoDataEntity == null) {
            return const Center(child: Text('TODO item not found'));
          }

          final remainTime =
              todoDataEntity.targetDurationSec - todoDataEntity.elapsedSec;

          return Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              todoDataEntity.title,
                              style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          TodoStatusChipWidget(
                            todoStatusEnum: todoDataEntity.status,
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        todoDataEntity.description.isEmpty
                            ? 'No description provided'
                            : todoDataEntity.description,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Center(
                        child: Column(
                          children: [
                            Text(
                              _formatTime(remainTime > 0 ? remainTime : 0),
                              style: TextStyle(
                                fontSize: 42.sp,
                                fontWeight: FontWeight.bold,
                                color: todoDataEntity.isTodoRunning
                                    ? AppColors.secondary
                                    : AppColors.primary,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              todoDataEntity.status == TodoStatusEnum.done
                                  ? 'Completed'
                                  : (todoDataEntity.isTodoRunning
                                        ? 'Running...'
                                        : 'Paused / Ready'),
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildTimerButton(
                      icon: Icons.play_arrow_rounded,
                      backgroundColor: AppColors.statusDoneText,
                      onPressed: todoDataEntity.status == TodoStatusEnum.done
                          ? null
                          : () => provider.startTimer(todoDataEntity.id),
                    ),
                    _buildTimerButton(
                      icon: Icons.pause_rounded,
                      backgroundColor: AppColors.accent,
                      onPressed: todoDataEntity.isTodoRunning
                          ? () => provider.pauseTimer(todoDataEntity.id)
                          : null,
                    ),
                    _buildTimerButton(
                      icon: Icons.stop_rounded,
                      backgroundColor: AppColors.deleteRed,
                      onPressed: todoDataEntity.status == TodoStatusEnum.done
                          ? null
                          : () => provider.stopTimer(todoDataEntity.id),
                    ),
                  ],
                ),

                const Spacer(),

                Visibility(
                  visible: ((todoDataEntity.status) != TodoStatusEnum.done),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      TodoFormBottomSheet.show(
                        context,
                        todoDataEntity: todoDataEntity,
                        todoProvider: provider,
                      );
                    },
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text(AppStrings.editButton),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 50.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _formatTime(int totalSecs) {
    final mins = totalSecs ~/ 60;
    final secs = totalSecs % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  Widget _buildTimerButton({
    required IconData icon,
    required Color backgroundColor,
    required VoidCallback? onPressed,
  }) {
    return IconButton.filled(
      iconSize: 30.sp,
      style: IconButton.styleFrom(backgroundColor: backgroundColor),
      icon: Icon(icon),
      tooltip: '',
      onPressed: onPressed,
    );
  }
}
