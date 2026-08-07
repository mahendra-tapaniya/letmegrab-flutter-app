import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/services/service_locator.dart';
import '../../domain/entities/todo_entity.dart';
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
      value: getIt<TodoProvider>()..loadTodos(),
      child: _TodoDetailsScopeView(todoId: todoId),
    );
  }
}

class _TodoDetailsScopeView extends StatelessWidget {
  final String todoId;

  const _TodoDetailsScopeView({required this.todoId});

  String _formatTime(int totalSecs) {
    final mins = totalSecs ~/ 60;
    final secs = totalSecs % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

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
          final todo = provider.getTodoById(todoId);

          if (todo == null) {
            return const Center(child: Text('TODO item not found'));
          }

          final remaining = todo.targetDurationSeconds - todo.elapsedSeconds;

          return Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Main Card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20.r),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(20.r),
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
                              todo.title,
                              style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          TodoStatusChipWidget(status: todo.status),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        todo.description.isEmpty
                            ? 'No description provided'
                            : todo.description,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(height: 20.h),

                      // Timer Display
                      Center(
                        child: Column(
                          children: [
                            Text(
                              _formatTime(remaining > 0 ? remaining : 0),
                              style: TextStyle(
                                fontSize: 42.sp,
                                fontWeight: FontWeight.bold,
                                color: todo.isRunning
                                    ? AppColors.secondary
                                    : AppColors.primary,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              todo.status == TodoStatus.done
                                  ? 'Completed'
                                  : (todo.isRunning
                                  ? 'Running...'
                                  : 'Paused / Ready'),
                              style: TextStyle(
                                fontSize: 13.sp,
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

                // Control Buttons (Play, Pause, Stop)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Play Button
                    IconButton.filled(
                      iconSize: 32.sp,
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.statusDoneText,
                      ),
                      icon: const Icon(Icons.play_arrow_rounded),
                      tooltip: '',
                      onPressed: todo.status == TodoStatus.done
                          ? null
                          : () => provider.startTimer(todo.id),
                    ),
                    // Pause Button
                    IconButton.filled(
                      iconSize: 32.sp,
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.accent,
                      ),
                      icon: const Icon(Icons.pause_rounded),
                      tooltip: '',
                      onPressed: todo.isRunning
                          ? () => provider.pauseTimer(todo.id)
                          : null,
                    ),
                    // Stop / Finish Button
                    IconButton.filled(
                      iconSize: 32.sp,
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.deleteRed,
                      ),
                      icon: const Icon(Icons.stop_rounded),
                      tooltip: '',
                      onPressed: todo.status == TodoStatus.done
                          ? null
                          : () => provider.stopTimer(todo.id),
                    ),
                  ],
                ),

                const Spacer(),

                // Edit Button
                ElevatedButton.icon(
                  onPressed: () {
                    TodoFormBottomSheet.show(
                      context,
                      todoData: todo,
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
              ],
            ),
          );
        },
      ),
    );
  }
}