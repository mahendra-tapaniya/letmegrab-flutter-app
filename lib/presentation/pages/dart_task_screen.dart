import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/services/service_locator.dart';
import '../state/dart_task_provider.dart';
import '../widgets/custom_app_bar_widget.dart';

class DartTaskScreen extends StatelessWidget {
  const DartTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<DartTaskProvider>(
      create: (BuildContext buildContext) {
        final provider = getIt<DartTaskProvider>();
        provider.executeDefaultTask();
        return provider;
      },
      child: const _DartTaskView(),
    );
  }
}

class _DartTaskView extends StatefulWidget {
  const _DartTaskView();

  @override
  State<_DartTaskView> createState() => _DartTaskViewState();
}

class _DartTaskViewState extends State<_DartTaskView> {
  late TextEditingController _textInputController;

  @override
  void initState() {
    super.initState();
    _textInputController = TextEditingController(
      text: AppStrings.defaultInputValue,
    );
  }

  @override
  void dispose() {
    _textInputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBarWidget(
        title: AppStrings.dartTaskTitle,
        showBackButton: true,
      ),
      body: Consumer<DartTaskProvider>(
        builder:
            (
              BuildContext context,
              DartTaskProvider dartTaskProvider,
              Widget? child,
            ) {
              return Padding(
                padding: EdgeInsets.all(12.r),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(color: Colors.black12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.inputLabel,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            TextField(
                              controller: _textInputController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: 'e.g. 9, 7, 6, 5, 9, 3, 4, 4, 2',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 12.h,
                                ),
                              ),
                            ),
                            SizedBox(height: 16.h),
                            ElevatedButton(
                              onPressed: () {
                                dartTaskProvider.processRawString(
                                  _textInputController.text,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: AppColors.cardBackground,
                                minimumSize: Size(double.infinity, 48.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                              child: Text(
                                AppStrings.executeButton,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 24.h),

                      _ResultDisplayCard(
                        title: AppStrings.rawInputHeading,
                        value: '[${dartTaskProvider.rawInput.join(', ')}]',
                        color: AppColors.textSecondary,
                        icon: Icons.list_alt_rounded,
                      ),

                      SizedBox(height: 16.h),

                      _ResultDisplayCard(
                        title: AppStrings.processedOutputHeading,
                        value:
                            '[${dartTaskProvider.processedOutput.join(', ')}]',
                        color: AppColors.primary,
                        icon: Icons.check_circle_rounded,
                      ),
                    ],
                  ),
                ),
              );
            },
      ),
    );
  }
}

class _ResultDisplayCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const _ResultDisplayCard({
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
