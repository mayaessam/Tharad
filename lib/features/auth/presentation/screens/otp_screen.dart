import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../viewmodel/auth_cubit.dart';
import '../widgets/otp.dart';
import '../widgets/primary_button.dart';
import '../../../../core/utilis/error_chip.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final int otpLength = 4;
  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;

  Timer? _timer;
  int secondsRemaining = 59;

  @override
  void initState() {
    super.initState();
    controllers =
        List.generate(otpLength, (_) => TextEditingController());
    focusNodes = List.generate(otpLength, (_) => FocusNode());
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    secondsRemaining = 59;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining == 0) {
        timer.cancel();
      } else {
        setState(() => secondsRemaining--);
      }
    });
  }

  String get otpCode =>
      controllers.map((e) => e.text).join();

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in controllers) {
      c.dispose();
    }
    for (final f in focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthSuccess) {
              Navigator.pushReplacementNamed(context, '/home_screen');
            }

            if (state is AuthVerified) {
              Navigator.pushReplacementNamed(context, '/success_screen');
            }

            if (state is AuthError) {
              ErrorChip.show(context, state.message);
            }
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 110.h),

                Image.asset(
                  'assets/images/Asset 1@3x 1.png',
                  height: 58.h,
                ),

                SizedBox(height: 116.h),

                Text(
                  'otp_title'.tr(),
                  style: AppTextStyles.heading20Bold,
                ),

                SizedBox(height: 8.h),

                Text(
                  'otp_description'.tr(),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body10Medium.copyWith(
                    color: AppColors.body,
                  ),
                ),

                SizedBox(height: 40.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    otpLength,
                        (index) => OtpBox(
                      controller: controllers[index],
                      focusNode: focusNodes[index],
                      nextFocus:
                      index < otpLength - 1 ? focusNodes[index + 1] : null,
                      previousFocus:
                      index > 0 ? focusNodes[index - 1] : null,
                    ),
                  ),
                ),

                SizedBox(height: 12.h),

                Row(
                  children: [
                    GestureDetector(
                      onTap: secondsRemaining == 0
                          ? () {
                        _startTimer();
                      }
                          : null,
                      child: Text(
                        'resend'.tr(),
                        style: AppTextStyles.body10Medium.copyWith(
                          color: secondsRemaining == 0
                              ? AppColors.foundationBlueNormal
                              : AppColors.body,
                        ),
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      secondsRemaining > 0
                          ? '00:${secondsRemaining.toString().padLeft(2, '0')} Sec'
                          : '',
                      style: AppTextStyles.body10Medium.copyWith(
                        color: AppColors.body,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 40.h),

                PrimaryButton(
                  text: 'continue'.tr(),
                  onTap: () {
                    if (otpCode.length < otpLength) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('أدخل رمز التحقق كامل'),
                        ),
                      );
                      return;
                    }

                    final args = ModalRoute.of(context)?.settings.arguments;
                    if (args is! String) {
                       ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Session Error: Missing Email')),
                      );
                      return;
                    }
                    final email = args;
                    context.read<AuthCubit>().verifyOtp(otp: otpCode, email: email);
                  },
                ),

                SizedBox(height: 32.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
