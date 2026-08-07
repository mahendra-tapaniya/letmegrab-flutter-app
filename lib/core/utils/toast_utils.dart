import 'package:app/core/constants/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

void showCustomToast(String message, {bool isError = false}) {
  Fluttertoast.cancel();
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 2,
    backgroundColor: !isError ? AppColors.statusDoneText : AppColors.deleteRed,
    textColor: AppColors.cardBackground,
    fontSize: 16.sp,
  );
}
