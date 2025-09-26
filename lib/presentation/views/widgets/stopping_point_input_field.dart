import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import '../../../core/constants/app_colors.dart';

class StoppingPointInputField extends StatelessWidget {
  final TextEditingController? controller;
  final bool? withMapIcon;
  final bool enabled;
  final VoidCallback? onMapTap;

  const StoppingPointInputField({
    super.key,
    this.controller,
    this.enabled = true,
    this.withMapIcon,
    this.onMapTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(TablerIcons.navigation, color: AppColors.primaryLight),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Prochain arrêt",
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: AppColors.primaryLight,
                  ),
                ),
                const SizedBox(height: 5),
                TextField(
                  controller: controller,
                  style: Theme.of(context).textTheme.bodyMedium,
                  decoration: InputDecoration(
                    enabled: enabled,
                    hintStyle: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(color: Colors.grey[700]),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),

                    hintText: "Entrez une adresse",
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
              : Material(
                color: AppColors.primaryLight.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: onMapTap,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(TablerIcons.map, color: AppColors.primaryLight),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
