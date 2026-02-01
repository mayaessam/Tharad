import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isEnabled;
  final double? width;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isEnabled = true,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: Container(
        width: width,
        height: 48.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),
          gradient: isEnabled
              ? AppColors.primaryGradient
              : LinearGradient(
            colors: [
              AppColors.body,
              AppColors.body,
            ],
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: AppTextStyles.body12Regular.copyWith(
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
