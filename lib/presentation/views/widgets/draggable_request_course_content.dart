import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/app/routes/app_router.dart';
import '../../../core/constants/app_colors.dart';
import 'car_type_selector.dart';
import 'course_input_card.dart';
import 'draggable_course_stopping_points_sheet.dart';
import 'show_payment_mode_sheet.dart';
import 'show_tarif_info_dialog.dart';

class DraggableRequestCourseContent extends StatelessWidget {
  const DraggableRequestCourseContent({super.key});

  @override
  Widget build(BuildContext context) {
    final distance = "800m";
    final carTypes = [
      {
        "label": "Mini",
        "price": "800 FCFA",
        "image": "assets/images/mini.png",
        "selected": true,
      },
      {
        "label": "Prime",
        "price": "1 000 FCFA",
        "image": "assets/images/prime.png",
        "selected": false,
      },
      {
        "label": "Pro",
        "price": "1 300 FCFA",
        "image": "assets/images/pro.png",
        "selected": false,
      },
    ];

    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      minChildSize: 0.55,
      maxChildSize: 0.95,
      expand: true,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
          ),
          padding: const EdgeInsets.fromLTRB(15, 12, 15, 0),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(TablerIcons.chevron_left, color: Colors.grey),
                    ),
                    Text(
                      "Course demandée",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: AppColors.primaryLight,
                      ),
                    ),
                    InkWell(
                      onTap: () => showTarifInfoDialog(context),
                      child: Row(
                        children: [
                          Image.asset("assets/images/taxi.png"),
                          const SizedBox(width: 5),
                          Image.asset("assets/images/tarif.png"),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                // Carte adresses
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, AppRouter.destinationScreen);
                  },
                  child: CourseInputCard(noFieldActive: true),
                ),
                const SizedBox(height: 16),
                // Ajouter des points d'arrêt + distance
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      child: Text("Ajouter des points d’arrêt"),
                    ),
                    const Spacer(),
                    Text(
                      "Distance: ",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      distance,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: AppColors.primaryLight,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                CarTypeSelector(carTypes: carTypes),
                const SizedBox(height: 16),
                // Pour maintenant + Plus d'options
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              TablerIcons.clock,
                              color: AppColors.primaryLight,
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                "Pour maintenant",
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(overflow: TextOverflow.ellipsis),
                              ),
                            ),
                            Icon(Icons.chevron_right, color: Colors.grey),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: InkWell(
                        onTap: () => showCourseStoppindPointsSheet(context),
                        child: Container(
                          height: 50,
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                TablerIcons.adjustments,
                                color: AppColors.primaryLight,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                "Plus d’options",
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Bouton commander
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: const Text("Je commande ce taxi"),
                      ),
                    ),
                    const SizedBox(width: 15),
                    InkWell(
                      onTap: () => showPaymentModeSheet(context),
                      splashColor: AppColors.primaryLight.withValues(
                        alpha: 0.3,
                      ),
                      child: Row(
                        children: [
                          Image.asset("assets/images/cash.png"),
                          const SizedBox(width: 3),
                          Icon(
                            TablerIcons.caret_down_filled,
                            color: AppColors.primaryLight.withValues(
                              alpha: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      },
    );
  }
}
