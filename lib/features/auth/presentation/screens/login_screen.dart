import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../widgets/input_field.dart';
import '../widgets/primary_button.dart';
import '../../viewmodel/auth_cubit.dart';
import '../../../../core/utilis/error_chip.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isRememberMe = false;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthLoading) {

        }

        if (state is AuthSuccess) {
          Navigator.pushReplacementNamed(context, '/home_screen');
        }

        if (state is AuthOtpRequired) {
          Navigator.pushReplacementNamed(
            context,
            '/otp_screen',
          );
        }

        if (state is AuthError) {
          ErrorChip.show(context, state.message);
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: GestureDetector(
                      onTap: () {
                        context.setLocale(
                          context.locale.languageCode == 'ar'
                              ? const Locale('en')
                              : const Locale('ar'),
                        );
                      },

                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'English',
                            style: TextStyle(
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
                  SizedBox(height: 100.h),
                  Center(
                    child: Image.asset(
                      'assets/images/Asset 1@3x 1.png',
                      height: 58.h,
                    ),
                  ),
                  SizedBox(height: 100.h),
                  Text(
                    'login'.tr(),
                    style: AppTextStyles.heading20Bold,
                  ),
                  SizedBox(height: 24.h),
                  InputField(
                    label:'email'.tr(),
                    hint: 'Tharad@gmail.com',
                    controller: emailController,
                    validator: (v) =>
                    v!.contains('@') ? null : 'بريد غير صالح',
                  ),
                  SizedBox(height: 12.h),
                  InputField(
                    label: 'password'.tr(),
                    hint: '********',
                    controller: passwordController,
                    isPassword: true,
                    validator: (v) =>
                    v!.length < 6 ? 'كلمة المرور ضعيفة' : null,
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Text(
                      'forgot_password'.tr(),
                      style: AppTextStyles.body10Medium.copyWith(
                        color: AppColors.foundationBlueNormal,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text( 'remember_me'.tr(),
                            style: AppTextStyles.textFieldRegular),
                        Checkbox(
                          value: isRememberMe,
                          onChanged: (v) =>
                              setState(() => isRememberMe = v!),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40.h),
                  PrimaryButton(
                    text: 'login_button'.tr(),
                    onTap: _submit,
                  ),
                  SizedBox(height: 12.h),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'no_account'.tr() ,
                          style: AppTextStyles.body10Medium,
                        ),
                        TextSpan(
                          text: 'create_account'.tr(),
                          style: AppTextStyles.body10Medium.copyWith(
                            color: AppColors.foundationBlueNormal,
                            fontWeight: FontWeight.w600,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushNamed(context, '/register_screen');
                            },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 156.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
