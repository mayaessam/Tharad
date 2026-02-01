import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../widgets/primary_button.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),

              Container(
                width: 100.w,
                height: 100.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary1,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 60,
                ),
              ),

              SizedBox(height: 32.h),

              Text(
                'success_title'.tr(),
                style: AppTextStyles.heading20Bold,
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 12.h),

              Text(
                'success_description'.tr(),
                style: AppTextStyles.body12Regular.copyWith(
                  color: AppColors.body,
                ),
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              PrimaryButton(
                text: 'login_button'.tr(),
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/login_screen', (route) => false);
                },
              ),

              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
