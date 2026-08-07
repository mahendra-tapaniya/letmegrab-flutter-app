import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/services/service_locator.dart';
import '../../core/utils/toast_utils.dart';
import '../../domain/entities/todo_data_entity.dart';
import '../state/todo_provider.dart';
import '../widgets/custom_app_bar_widget.dart';
import '../widgets/todo_form_bottom_sheet.dart';
import '../widgets/todo_item_widget.dart';

class TodoListPage extends StatelessWidget {
  const TodoListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TodoProvider>.value(
      value: getIt<TodoProvider>()..loadTodo(),
      child: const _TodoListScopeView(),
    );
  }
}

class _TodoListScopeView extends StatelessWidget {
  const _TodoListScopeView();

  @override
  Widget build(BuildContext context) {
    final todoProvider = context.watch<TodoProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBarWidget(
        title: AppStrings.todoListTitle,
        showBackButton: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          children: [
            TextField(
              onChanged: todoProvider.setSearchQuery,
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
              child: todoProvider.todoDataEntityList.isEmpty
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
                      itemCount: todoProvider.todoDataEntityList.length,
                      separatorBuilder: (BuildContext context, int index) =>
                          SizedBox(height: 12.h),
                      itemBuilder: (BuildContext context, int index) {
                        final TodoDataEntity todoData = todoProvider.todoDataEntityList[index];
                        return TodoItemWidget(
                          todoDataEntity: todoData,
                          onTap: () => context.pushNamed(
                            AppRoutes.todoDetailsName,
                            pathParameters: {'id': todoData.id},
                          ),
                          onDelete: () async {
                            await todoProvider.deleteTodo(todoData.id);
                            if (context.mounted) {
                              showCustomToast('Deleted successfully!');
                            }
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.fromLTRB(16.r, 0.r, 16.r, 5.r),
        child: ElevatedButton.icon(
          onPressed: () {
            TodoFormBottomSheet.show(
              context,
              todoProvider: context.read<TodoProvider>(),
            );
          },
          icon: const Icon(Icons.add),
          label: const Text(AppStrings.saveButton),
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
    );
  }
}
