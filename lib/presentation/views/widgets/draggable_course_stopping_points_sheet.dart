import 'package:flutter/material.dart';
import 'package:gobabi/app/routes/app_router.dart';
import 'course_input_card.dart';
import 'stopping_point_input_field.dart';

void showCourseStoppindPointsSheet(BuildContext context) {
  final nextStopController = TextEditingController(text: "Entrez une adresse");
  final bool isAddStopEnabled =
      !(nextStopController.text.trim() == "Entrez une adresse");
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return DraggableScrollableSheet(
        initialChildSize: 0.55,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: SingleChildScrollView(
              controller: scrollController,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 18,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 18),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Text(
                      "Le trajet actuel",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    const SizedBox(height: 10),
                    CourseInputCard(noFieldActive: true),
                    const SizedBox(height: 10),
                    Text(
                      "Arrêts",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    const SizedBox(height: 10),
                    StoppingPointInputField(
                      enabled: false,
                      onMapTap: () {
                        Navigator.pushNamed(context, AppRouter.addressScreen);
                      },
                    ),
                    Opacity(
                      opacity: isAddStopEnabled ? 1.0 : 0.3,
                      child: OutlinedButton(
                        onPressed: isAddStopEnabled ? () {} : () {},
                        child: Text("Ajouter un autre point d’arrêt"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
