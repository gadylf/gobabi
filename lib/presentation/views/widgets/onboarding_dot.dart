import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

Widget onboardingDot({required int index, required int currentPage}) {
  return AnimatedContainer(
    duration: const Duration(milliseconds: 300),
    width: 24,
    height: 6,
    margin: const EdgeInsets.only(right: 5),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(3),
      color:
          currentPage >= index
              ? AppColors.primaryLight
              : Colors.grey.withValues(alpha: 0.5),
    ),
  );
}
