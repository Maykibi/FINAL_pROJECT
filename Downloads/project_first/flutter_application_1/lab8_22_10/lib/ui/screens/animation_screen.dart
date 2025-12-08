import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:lab8_22_10/constants/app_colors.dart';
import 'package:lab8_22_10/constants/text_styles_value.dart';

import '../widgets/language_switcher.dart';

class AnimationScreen extends StatelessWidget {
  const AnimationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ball = Container(
      width: 80,
      height: 80,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.green,
      ),
      child: const Icon(
        Icons.sports_soccer,
        size: 40,
        color: Colors.white,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'animation_title'.tr(),
          style: AppTextStyles.px12blue.copyWith(fontSize: 18),
        ),
        actions: const [
          LanguageSwitcher(),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ball
                .animate(onPlay: (controller) => controller.repeat())
                .moveY(
                  begin: -40,
                  end: 40,
                  duration: 800.ms,
                  curve: Curves.easeInOut,
                )
                .then()
                .moveY(
                  begin: 40,
                  end: -40,
                  duration: 800.ms,
                  curve: Curves.easeInOut,
                ),
            const SizedBox(height: 24),
            Text(
              'Football is life.\nNews, scores and stories – in one app.',
              textAlign: TextAlign.center,
              style: AppTextStyles.px12blue.copyWith(fontSize: 16),
            )
                .animate()
                .fadeIn(duration: 600.ms, delay: 400.ms)
                .slideY(begin: 0.2, end: 0),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // ANIMATION
        selectedItemColor: AppColors.secondary,
        unselectedItemColor: AppColors.LightGreyColor,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.article),
            label: 'news'.tr(),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.animation),
            label: 'animation'.tr(),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.history),
            label: 'history'.tr(),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: 'options'.tr(),
          ),
        ],
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/news');
          } else if (index == 1) {
            // уже здесь
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/history');
          } else if (index == 3) {
            Navigator.pushReplacementNamed(context, '/options');
          }
        },
      ),
    );
  }
}
