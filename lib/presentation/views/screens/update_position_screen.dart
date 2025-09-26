import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/course_provider.dart';
import '../widgets/pickup_input_field.dart';

class UpdatePositionScreen extends StatelessWidget {
  const UpdatePositionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pickupController = TextEditingController();
    final courseProvider = Provider.of<CourseProvider>(context);

    final List<String> addresses = [
      "Rue G37, 483",
      "Rue G37, 484",
      "Rue G37, 485",
      "Rue G37, 486",
    ];
    return Scaffold(
      appBar: AppBar(title: Text("Modifier ma position")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Prise en charge
            PickupInputField(
              controller: pickupController,
              onMapTap: () {
                // Action sur l'icône carte
              },
            ),
            // Position GPS
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(TablerIcons.map_pin, color: Color(0xFF7B4FFF)),
              title: Text(
                "Votre position selon le GPS",
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: const Color(0xFF7B4FFF),
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                courseProvider.setDeparture("Rue G37, 483");
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 8),
            // Suggestions d'adresses
            Expanded(
              child: ListView.separated(
                itemCount: addresses.length,
                separatorBuilder: (_, __) => const SizedBox(height: 4),
                itemBuilder:
                    (context, index) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        TablerIcons.location,
                        color: Colors.grey[400],
                      ),
                      title: Text(
                        addresses[index],
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Colors.grey[700],
                        ),
                      ),
                      onTap: () {
                        Navigator.pop(context, addresses[index]);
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
