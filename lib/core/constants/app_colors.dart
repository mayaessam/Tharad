import 'package:flutter/material.dart';

class AppColors {
  static const Color primary1 = Color(0xFF54B7BB);
  static const Color primary2 = Color(0xFF265355);
  static const Color foundationBlueDarker = Color(0xFF0D1D1E);
  static const Color foundationBlueNormal = Color(0xFF42867B);
  static const Color textField= Color(0xFF265355);
  static const Color imagePicker= Color(0xFF998C8C);
  static const Color body= Color(0xFF998C8C);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary1, primary2],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
