import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/services/service_locator.dart';
import '../../core/utils/toast_utils.dart';
import '../../domain/entities/todo_entity.dart';
import '../state/todo_provider.dart';
import '../widgets/custom_app_bar_widget.dart';
import '../widgets/todo_form_bottom_sheet.dart';
import '../widgets/todo_item_widget.dart';

class TodoListPage extends StatelessWidget {
  const TodoListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TodoProvider>.value(
      value: getIt<TodoProvider>()..loadTodos(),
      child: const _TodoListScopeView(),
    );
  }
}

class _TodoListScopeView extends StatelessWidget {
  const _TodoListScopeView();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TodoProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBarWidget(
        title: AppStrings.todoListTitle,
        showBackButton: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          TodoFormBottomSheet.show(
            context,
            todoProvider: context.read<TodoProvider>(),
          );
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          children: [
            TextField(
              onChanged: provider.setSearchQuery,
              decoration: InputDecoration(
                hintText: AppStrings.searchPlaceholder,
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.cardBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  borderSide: const BorderSide(color: Colors.black12),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: provider.todos.isEmpty
                  ? Center(
                      child: Text(
                        AppStrings.emptyTodoList,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    )
                  : ListView.separated(
                      itemCount: provider.todos.length,
                      separatorBuilder: (BuildContext context, int index) =>
                          SizedBox(height: 12.h),
                      itemBuilder: (BuildContext context, int index) {
                        final TodoEntity todoData = provider.todos[index];
                        return TodoItemWidget(
                          todo: todoData,
                          onTap: () => context.pushNamed(
                            'todoDetails',
                            pathParameters: {'id': todoData.id},
                          ),
                          onDelete: () async {
                            await provider.deleteTodo(todoData.id);
                            if (context.mounted) {
                              showCustomToast('TODO deleted');
                            }
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
