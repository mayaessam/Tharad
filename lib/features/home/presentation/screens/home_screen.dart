import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../profile/presentation/widgets/bottom_nav_bar.dart';
import '../../viewmodel/home_cubit.dart';
import '../../viewmodel/home_states.dart';
import '../widgets/bullet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';

    return BlocProvider(
      create: (context) => HomeCubit()..fetchHomeData(),
      child: Scaffold(
        extendBody: true,
        body: Directionality(
          textDirection: isArabic ? ui.TextDirection.rtl : ui.TextDirection.ltr,
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is HomeError) {
                return Center(child: Text(state.message));
              }

              if (state is HomeLoaded) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [

                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.only(
                          top: 48.h,
                          left: 20.w,
                          right: 20.w,
                          bottom: 40.h,
                        ),
                        decoration: const BoxDecoration(
                          gradient: AppColors.primaryGradient,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'home_welcome'.tr(),
                              style: AppTextStyles.body12Regular.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.all(6.w),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.notifications,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        transform: Matrix4.translationValues(0, -24.h, 0),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(28.r),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 40.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  vertical: 22.h,
                                  horizontal: 16.w,
                                ),
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryGradient,
                                  borderRadius: BorderRadius.circular(14.r),
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Positioned(
                                      top: 6.h,
                                      child: Icon(
                                        Icons.change_history,
                                        size: 28.sp,
                                        color: Colors.white.withOpacity(0.35),
                                      ),
                                    ),
                                    Text(
                                      'home_banner'.tr(),
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.body12Regular.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 28.h),

                              Text(
                                'home_about_title'.tr(),
                                style: AppTextStyles.heading20Bold,
                              ),

                              SizedBox(height: 12.h),

                              Text(
                                'home_description'.tr(),
                                style: AppTextStyles.body12Medium,
                              ),

                              SizedBox(height: 28.h),

                              Text(
                                'home_work_title'.tr(),
                                style: AppTextStyles.heading20Bold,
                              ),

                              SizedBox(height: 18.h),
                              Bullet(text: 'home_bullet_1'.tr()),
                              Bullet(text: 'home_bullet_2'.tr()),
                              Bullet(text: 'home_bullet_3'.tr()),
                              Bullet(text: 'home_bullet_4'.tr()),
                              Bullet(text: 'home_bullet_5'.tr()),

                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
        bottomNavigationBar: const MainBottomNav(currentIndex: 0),
      ),
    );
  }

}
