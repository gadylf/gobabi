import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:provider/provider.dart';
import '../../../app/routes/app_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../viewmodels/course_provider.dart';

class UpdatePositionSheet extends StatelessWidget {
  const UpdatePositionSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final courseProvider = Provider.of<CourseProvider>(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Header violet arrondi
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
                  "Modifier ma position",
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
            InkWell(
              onTap: () async {
                final address =
                    await Navigator.of(
                          context,
                        ).pushNamed(AppRouter.updatePositionScreen)
                        as String?;

                if (address != null) {
                  courseProvider.setDeparture(address);
                }
              },
              child: Column(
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
            ),

            const SizedBox(height: 24),
            Container(
              height: MediaQuery.of(context).size.height * 0.6,
              decoration: BoxDecoration(color: Colors.grey[200]),
              child: Center(
                child: Icon(TablerIcons.pin, color: Colors.red, size: 30),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 20, bottom: 0, left: 20, right: 20),
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("OK"),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
