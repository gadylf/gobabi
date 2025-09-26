import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/presentation/viewmodels/course_provider.dart';
import 'package:gobabi/presentation/views/widgets/app_stepper.dart';
import 'package:provider/provider.dart';

import '../../../app/routes/app_router.dart';
import '../../../core/constants/app_colors.dart';
import 'pickup_input_field.dart';

class SavePositionSheet extends StatefulWidget {
  const SavePositionSheet({super.key});

  @override
  State<SavePositionSheet> createState() => _SavePositionSheetState();
}

class _SavePositionSheetState extends State<SavePositionSheet> {
  int step = 1;
  final pickupController = TextEditingController();
  final titleController = TextEditingController();
  final descController = TextEditingController();
  String selectedType = "Domicile";
  final List<Map<String, dynamic>> types = [
    {"label": "Domicile", "icon": TablerIcons.home},
    {"label": "Travail", "icon": TablerIcons.briefcase},
    {"label": "École", "icon": TablerIcons.school},
  ];
  @override
  Widget build(BuildContext context) {
    final courseProvider = Provider.of<CourseProvider>(context);
    return Stack(
      children: [
        Column(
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
                      onPressed: () {
                        if (step == 1) {
                          Navigator.of(context).pop();
                        } else {
                          setState(() => step = 1);
                        }
                      },
                    ),
                  ),
                  Center(
                    child: Text(
                      "Enregistrer une adresse",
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
                  onTap: () {
                    Navigator.of(
                      context,
                    ).pushNamed(AppRouter.updatePositionScreen);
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
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    spacing: 5,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      2,
                      (index) =>
                          appStepper(index: index, currentPage: step - 1),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                if (step == 1) ...[
                  Container(
                    height: MediaQuery.of(context).size.height * 0.55,
                    decoration: BoxDecoration(color: Colors.grey[200]),
                    child: Center(
                      child: Icon(TablerIcons.pin, color: Colors.red, size: 30),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      children: [
                        PickupInputField(
                          controller: pickupController,
                          onMapTap: () {},
                          withMapIcon: false,
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() => step = 2);
                            },
                            child: Text("Suivant"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (step == 2) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Titre de la destination",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(
                            color: Colors.grey[800],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 5),
                        TextFormField(
                          decoration: InputDecoration(
                            hintText: "Maison de livlic...",
                          ),
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          value: selectedType,
                          icon: Icon(TablerIcons.chevron_down),
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: Colors.grey.shade300,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                          ),
                          items:
                              types.map((type) {
                                return DropdownMenuItem<String>(
                                  value: type["label"],
                                  child: Row(
                                    children: [
                                      Icon(
                                        type["icon"],
                                        color: AppColors.primaryLight,
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        type["label"],
                                        style:
                                            Theme.of(
                                              context,
                                            ).textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedType = value!;
                            });
                          },
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Description",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(
                            color: Colors.grey[800],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 5),
                        TextFormField(
                          maxLines: 5,
                          decoration: InputDecoration(
                            hintText: "Petite description...",
                          ),
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text("OK"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ],
    );
  }
}
