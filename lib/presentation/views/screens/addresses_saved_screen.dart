import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import '../../../core/constants/app_colors.dart';

class AddressesSavedScreen extends StatelessWidget {
  const AddressesSavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final addresses = [
      "Rue E83",
      "Rue E82",
      "Rue E183",
      "Rue F34",
      "Rue E82",
      "Rue E183",
      "Rue F34",
    ];

    return Scaffold(
      appBar: AppBar(title: Text("Adresses enregistrées")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            children: [
              Expanded(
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
                          // Action de suppression à implémenter
                        },
                      ),
                      onTap: () {
                        // Action de sélection à implémenter
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
