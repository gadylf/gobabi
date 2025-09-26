import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

Widget appStepper({required int index, required int currentPage}) {
  return Expanded(
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      // width: double.infinity,
      height: 3,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color:
            currentPage >= index
                ? AppColors.primaryLight
                : Colors.grey.withValues(alpha: 0.5),
      ),
    ),
  );
}
