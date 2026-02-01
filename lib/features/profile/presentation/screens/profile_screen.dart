import 'dart:io';
import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../auth/presentation/widgets/input_field.dart';
import '../../../auth/presentation/widgets/primary_button.dart';
import '../../../auth/presentation/widgets/image_picker.dart';
import '../../viewmodel/profile_cubit.dart';
import '../../viewmodel/profile_state.dart';
import '../widgets/gradient_container.dart';
import '../widgets/bottom_nav_bar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final userNameController = TextEditingController();
  final emailController = TextEditingController();
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  File? selectedImage;
  String? profileImage;
  String? errorMessage;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<ProfileCubit>().updateProfile(
        username: userNameController.text.trim(),
        email: emailController.text.trim(),
        password: oldPasswordController.text.trim(),
        newPassword: newPasswordController.text.trim(),
        newPasswordConfirmation: confirmPasswordController.text.trim(),
        image: selectedImage,
      );
      Navigator.pushNamed(context,'/login_screen');
    }
  }

  @override
  void dispose() {
    userNameController.dispose();
    emailController.dispose();
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';

    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileLoaded) {
          userNameController.text = state.profile.username;
          emailController.text = state.profile.email;
          if (state.profile.image != null) {
            profileImage = state.profile.image;
          }
        }

        if (state is ProfileError) {
          errorMessage = state.message;
        }

        if (state is ProfileUpdated) {
          errorMessage = null;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('success_description'.tr()),
              backgroundColor: Colors.green,
            ),
          );
          oldPasswordController.clear();
          newPasswordController.clear();
          confirmPasswordController.clear();
        }
      },
      child: Scaffold(
        extendBody: true,
        body: Directionality(
          textDirection: isArabic ? ui.TextDirection.rtl : ui.TextDirection.ltr,
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  const GradientContainer(),

                  Container(
                    transform: Matrix4.translationValues(0, -28.h, 0),
                    width: double.infinity,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28.r),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 32.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (errorMessage != null)
                            Container(
                              margin: EdgeInsets.only(bottom: 16.h),
                              padding: EdgeInsets.all(12.w),
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(color: Colors.red.shade200),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.error_outline, color: Colors.red, size: 20.sp),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: Text(
                                      errorMessage!,
                                      style: TextStyle(
                                        color: Colors.red.shade700,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => setState(() => errorMessage = null),
                                    child: Icon(Icons.close, color: Colors.red, size: 18.sp),
                                  ),
                                ],
                              ),
                            ),

                          Align(
                            alignment: isArabic ? Alignment.topLeft : Alignment.topRight,
                            child: GestureDetector(
                              onTap: () {
                                context.setLocale(
                                  isArabic
                                      ? const Locale('en')
                                      : const Locale('ar'),
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'language'.tr(),
                                    style: const TextStyle(
                                      color: Color(0xFF0D1D1E),
                                      fontSize: 16,
                                    ),
                                  ),
                                  SizedBox(width: 6.w),
                                  Icon(
                                    Icons.language,
                                    size: 20.sp,
                                    color: AppColors.foundationBlueNormal,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: 16.h),

                          InputField(
                            label: 'username'.tr(),
                            hint: 'thar22',
                            controller: userNameController,
                            validator: (v) =>
                            v!.isEmpty ? 'username_required'.tr() : null,
                          ),

                          SizedBox(height: 12.h),

                          InputField(
                            label: 'email'.tr(),
                            hint: 'email@gmail.com',
                            controller: emailController,
                          ),

                          SizedBox(height: 12.h),

                          Text(
                            'profile_image'.tr(),
                            style: AppTextStyles.body10Medium,
                          ),

                          SizedBox(height: 8.h),

                          ImagePickerContainer(
                            initialImage: profileImage,
                            onImageSelected: (path) {
                              selectedImage = File(path);
                            },
                          ),

                          SizedBox(height: 12.h),

                          InputField(
                            label: 'password'.tr(),
                            hint: '********',
                            controller: oldPasswordController,
                            isPassword: true,
                          ),

                          SizedBox(height: 12.h),

                          InputField(
                            label: 'new_password'.tr(),
                            hint: '********',
                            controller: newPasswordController,
                            isPassword: true,

                          ),
                          SizedBox(height: 12.h),

                          InputField(
                            label: 'confirm_new_password'.tr(),
                            hint: '********',
                            controller: confirmPasswordController,
                            isPassword: true,
                            validator: (v) =>
                            v != newPasswordController.text
                                ? 'password_not_match'.tr()
                                : null,
                          ),

                          SizedBox(height: 28.h),

                          Center(
                            child: PrimaryButton(
                              text: 'save_changes'.tr(),
                              width: 234.w,
                              onTap: _submit,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: const MainBottomNav(currentIndex: 1),
      ),
    );
  }
}
