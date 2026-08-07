import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/toast_utils.dart';
import '../../domain/entities/todo_data_entity.dart';
import '../state/todo_provider.dart';

class TodoFormBottomSheet extends StatefulWidget {
  final TodoDataEntity? todoDataEntity;

  const TodoFormBottomSheet({super.key, this.todoDataEntity});

  static void show(
    BuildContext context, {
    TodoDataEntity? todoDataEntity,
    required TodoProvider todoProvider,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChangeNotifierProvider.value(
        value: todoProvider,
        child: TodoFormBottomSheet(todoDataEntity: todoDataEntity),
      ),
    );
  }

  @override
  State<TodoFormBottomSheet> createState() => _TodoFormBottomSheetState();
}

class _TodoFormBottomSheetState extends State<TodoFormBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late TextEditingController _minutesController;
  late TextEditingController _secondsController;

  @override
  void initState() {
    super.initState();
    final TodoDataEntity? editData = widget.todoDataEntity;
    _titleController = TextEditingController(text: editData?.title ?? '');
    _descController = TextEditingController(text: editData?.description ?? '');

    final initialSeconds = editData?.targetDurationSec ?? 60;
    _minutesController = TextEditingController(
      text: (initialSeconds ~/ 60).toString(),
    );
    _secondsController = TextEditingController(
      text: (initialSeconds % 60).toString(),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _minutesController.dispose();
    _secondsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      showCustomToast('Please enter a title', isError: true);
      return;
    }

    final mins = int.tryParse(_minutesController.text.trim()) ?? 0;
    final secs = int.tryParse(_secondsController.text.trim()) ?? 0;

    if (mins > 5) {
      showCustomToast('Minutes must be between 0 and 5', isError: true);
      return;
    }

    if (secs > 59) {
      showCustomToast('Seconds must be between 0 and 59', isError: true);
      return;
    }

    final int totalDuration = (mins * 60) + secs;

    if (totalDuration <= 0) {
      showCustomToast(
        'Please enter a valid time (at least 1 second)',
        isError: true,
      );
      return;
    }

    if (totalDuration > 300) {
      showCustomToast(
        'Total time cannot exceed 5 minutes (300 seconds)',
        isError: true,
      );
      return;
    }

    final newTodo = TodoDataEntity(
      id:
          widget.todoDataEntity?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: _descController.text.trim(),
      targetDurationSec: totalDuration,
      elapsedSec: widget.todoDataEntity?.elapsedSec ?? 0,
      status: widget.todoDataEntity?.status ?? TodoStatusEnum.todo,
      isTodoRunning: widget.todoDataEntity?.isTodoRunning ?? false,
    );

    final provider = context.read<TodoProvider>();
    await provider.addOrUpdateTodo(newTodo);

    if (mounted) {
      showCustomToast(
        widget.todoDataEntity != null
            ? 'Updated successfully!'
            : 'Added successfully!',
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.todoDataEntity != null;

    return Container(
      padding: EdgeInsets.only(
        top: 20.r,
        left: 20.r,
        right: 20.r,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20.r,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isEditing ? AppStrings.editTodoTitle : AppStrings.addTodoTitle,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 16.h),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: AppStrings.titleFieldLabel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                textAlign: TextAlign.start,
                decoration: InputDecoration(
                  labelText: AppStrings.descFieldLabel,
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _minutesController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(1),
                      ],
                      decoration: InputDecoration(
                        labelText: AppStrings.minutesLabel,
                        hintText: '0 - 5',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: TextFormField(
                      controller: _secondsController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(2),
                      ],
                      decoration: InputDecoration(
                        labelText: AppStrings.secondsLabel,
                        hintText: '0 - 59',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        minimumSize: Size(double.infinity, 48.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: const Text(AppStrings.cancelButton),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        minimumSize: Size(double.infinity, 48.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        isEditing
                            ? AppStrings.updateButton
                            : AppStrings.saveButton,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
