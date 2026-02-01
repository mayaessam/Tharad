import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class MainBottomNav extends StatelessWidget {
  final int currentIndex;

  const MainBottomNav({
    super.key,
    required this.currentIndex,
  });

  void _onTap(BuildContext context, int index, bool isRtl) {

    final actualIndex = isRtl ? (1 - index) : index;
    if (actualIndex == currentIndex) return;

    if (actualIndex == 0) {
      Navigator.pushReplacementNamed(context, '/home_screen');
    } else {
      Navigator.pushReplacementNamed(context, '/profile_screen');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == ui.TextDirection.rtl;

    final items = [
      BottomNavigationBarItem(
        icon: const Icon(Icons.home),
        label: 'home'.tr(),
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.person),
        label: 'profile'.tr(),
      ),
    ];

    final displayIndex = isRtl ? (1 - currentIndex) : currentIndex;

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(24),
        topRight: Radius.circular(24),
      ),
      child: BottomNavigationBar(
        currentIndex: displayIndex,
        onTap: (index) => _onTap(context, index, isRtl),

        backgroundColor: const Color(0xFFF4F7F6),
        selectedItemColor: const Color(0xFF2C6062),
        unselectedItemColor: const Color(0xFFADADAC),
        type: BottomNavigationBarType.fixed,

        items: isRtl ? items.reversed.toList() : items,
      ),
    );
  }
}
