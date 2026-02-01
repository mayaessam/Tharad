import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../viewmodel/auth_cubit.dart';
import '../widgets/image_picker.dart';
import '../widgets/input_field.dart';
import '../widgets/primary_button.dart';
import '../../../../core/utilis/error_chip.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  String? selectedImagePath;

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().register(
        username: usernameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        passwordConfirmation: confirmPasswordController.text.trim(),
        imagePath: selectedImagePath,
      );
    }
  }

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) =>
              const Center(child: CircularProgressIndicator()),
            );
          }

          if (state is AuthOtpRequired) {
            Navigator.pop(context);
            Navigator.pushReplacementNamed(
                context,
                '/otp_screen',
                arguments: state.email 
            );
          }

          if (state is AuthError) {
            Navigator.pop(context);
            ErrorChip.show(context, state.message);
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Form(
              key: _formKey,
              child: Column(

                children: [
                  SizedBox(height: 32.h),

                  Image.asset(
                    'assets/images/Asset 1@3x 1.png',
                    height: 58.h,
                  ),

                  SizedBox(height: 40.h),

                  Text(
                    'register_title'.tr(),
                    style: AppTextStyles.heading20Bold,
                  ),

                  SizedBox(height: 24.h),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Text(
                      'profile_image'.tr(),
                      style: AppTextStyles.body10Medium,
                    ),
                  ),


                  SizedBox(height: 8.h),

                  ImagePickerContainer(
                    onImageSelected: (path) {
                      selectedImagePath = path;
                    },
                  ),

                  SizedBox(height: 20.h),

                  InputField(
                    label: 'username'.tr(),
                    hint: 'thar22',
                    controller: usernameController,
                    validator: (v) =>
                    v!.isEmpty ? 'username_required'.tr() : null,
                  ),

                  SizedBox(height: 12.h),

                  InputField(
                    label: 'email'.tr(),
                    hint: 'email@gmail.com',
                    controller: emailController,
                    validator: (v) =>
                    v!.contains('@') ? null : 'invalid_email'.tr(),
                  ),

                  SizedBox(height: 12.h),

                  InputField(
                    label: 'password'.tr(),
                    hint: '********',
                    controller: passwordController,
                    isPassword: true,
                    validator: (v) =>
                    v!.length < 6 ? 'weak_password'.tr() : null,
                  ),

                  SizedBox(height: 12.h),

                  InputField(
                    label: 'confirm_password'.tr(),
                    hint: '********',
                    controller: confirmPasswordController,
                    isPassword: true,
                    validator: (v) =>
                    v != passwordController.text
                        ? 'password_not_match'.tr()
                        : null,
                  ),

                  SizedBox(height: 40.h),

                  PrimaryButton(
                    text: 'create_account'.tr(),
                    onTap: _submit,
                  ),

                  SizedBox(height: 12.h),

                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'have_account'.tr(),
                          style: AppTextStyles.body10Medium,
                        ),
                        TextSpan(
                          text: 'login'.tr(),
                          style: AppTextStyles.body10Medium.copyWith(
                            color: AppColors.foundationBlueNormal,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 87.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
