import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/presentation/viewmodels/course_provider.dart';
import 'package:gobabi/presentation/views/widgets/save_position_sheet.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import 'update_position_sheet.dart';

class DraggablePositionSheet extends StatelessWidget {
  final Widget child;
  const DraggablePositionSheet({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: child,
          ),
        );
      },
    );
  }
}

class PositionSheet extends StatelessWidget {
  const PositionSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final courseProvider = Provider.of<CourseProvider>(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.primaryDark.withValues(alpha: 0.2),
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(8),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(
                    TablerIcons.chevron_left,
                    color: AppColors.primaryLight,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              Center(
                child: Text(
                  "Ma position",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: AppColors.primaryLight,
                  ),
                ),
              ),
            ],
          ),
        ),
        // Le reste du contenu
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Column(
              children: [
                Text(
                  courseProvider.departureAddress,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  "Cocody, Abidjan",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              height: MediaQuery.of(context).size.height * 0.55,
              decoration: BoxDecoration(color: Colors.grey[200]),
              child: Center(
                child: Icon(TablerIcons.pin, color: Colors.red, size: 30),
              ),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 76),
              child: Row(
                children: [
                  _ActionButton(
                    icon: TablerIcons.bookmark,
                    label: "Enregistrer la position",
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        builder:
                            (context) => DraggablePositionSheet(
                              child: SavePositionSheet(),
                            ),
                      );
                    },
                  ),
                  const SizedBox(width: 12),
                  _ActionButton(
                    icon: TablerIcons.share,
                    label: "Partager la position",
                    onTap: () {},
                  ),
                  const SizedBox(width: 12),
                  _ActionButton(
                    icon: TablerIcons.edit,
                    label: "Modifier la position",
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        builder:
                            (context) => DraggablePositionSheet(
                              child: UpdatePositionSheet(),
                            ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              shape: BoxShape.circle,
            ),
            width: 64,
            height: 64,
            child: IconButton(
              onPressed: onTap,
              color: AppColors.primaryLight,
              icon: Icon(icon, color: Colors.grey, size: 28),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
