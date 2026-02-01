import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const String fontFamily = 'Tajawal';

  static TextStyle heading20Bold = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.foundationBlueDarker,
  );

  static TextStyle body10Medium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.foundationBlueDarker,
  );

  static TextStyle body12Regular = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.foundationBlueDarker,
  );
  static TextStyle textFieldRegular = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.foundationBlueDarker,
  );
  static TextStyle imagePicker = TextStyle(
    fontFamily: fontFamily,
    fontSize: 8.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.foundationBlueDarker,
  );
  static TextStyle body12Medium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.body,
  );
}
