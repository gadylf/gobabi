import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../viewmodels/course_provider.dart';

class PickupInputField extends StatelessWidget {
  final TextEditingController controller;
  final bool? withMapIcon;
  final VoidCallback? onMapTap;

  const PickupInputField({
    super.key,
    required this.controller,
    this.withMapIcon,
    this.onMapTap,
  });

  @override
  Widget build(BuildContext context) {
    final courseProvider = Provider.of<CourseProvider>(context);
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(TablerIcons.current_location, color: AppColors.primaryLight),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Prise en charge",
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: AppColors.primaryLight,
                  ),
                ),
                const SizedBox(height: 5),
                TextField(
                  controller: controller,
                  style: Theme.of(context).textTheme.bodyMedium,
                  decoration: InputDecoration(
                    hintStyle: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(color: Colors.grey[700]),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),

                    hintText: courseProvider.departureAddress,
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
          withMapIcon == false
              ? SizedBox.shrink()
              : IconButton(
                onPressed: onMapTap,
                icon: Icon(TablerIcons.map, color: AppColors.primaryLight),
              ),
        ],
      ),
    );
  }
}
