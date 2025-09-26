import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/app/routes/app_router.dart';
import 'package:gobabi/core/constants/app_colors.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/course_provider.dart';
import '../widgets/course_input_card.dart';

class DestinationScreen extends StatefulWidget {
  const DestinationScreen({super.key});

  @override
  State<DestinationScreen> createState() => _DestinationScreenState();
}

class _DestinationScreenState extends State<DestinationScreen> {
  final pickupController = TextEditingController();
  final destinationController = TextEditingController();
  final List<String> addresses = [
    "Rue G37, 483",
    "Rue G37, 484",
    "Rue G37, 485",
    "Rue G37, 486",
  ];

  @override
  void dispose() {
    pickupController.dispose();
    destinationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final courseProvider = Provider.of<CourseProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Destination")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Prise en charge
            CourseInputCard(
              destinationController: destinationController,
              pickupController: pickupController,
              onMapTap: () {
                /* action carte */
              },
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.addressesSavedScreen);
              },
              borderRadius: BorderRadius.circular(20),
              splashColor: AppColors.primaryLight,
              child: Container(
                height: 50,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    Icon(
                      TablerIcons.bookmark_filled,
                      color: AppColors.primaryLight,
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text("Adresses enregistrées")),
                    Icon(TablerIcons.chevron_right, color: Colors.grey),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: ListView.separated(
                  padding: EdgeInsets.zero,
                  itemCount: addresses.length,
                  separatorBuilder:
                      (context, index) => Divider(
                        thickness: 1,
                        height: 10,
                        color: Colors.grey.withValues(alpha: 0.1),
                      ),
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Icon(
                        TablerIcons.history,
                        color: AppColors.primaryLight,
                      ),
                      title: Text(
                        addresses[index],
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      trailing: IconButton(
                        icon: const Icon(TablerIcons.x, color: Colors.grey),
                        onPressed: () {
                          setState(() {
                            addresses.removeAt(index);
                          });
                          // Action de suppression à implémenter
                        },
                      ),
                      onTap: () {
                        courseProvider.setDestination(addresses[index]);
                        Navigator.pushReplacementNamed(
                          context,
                          AppRouter.requestedCourseScreen,
                        );
                        // Action de sélection à implémenter
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
