import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/app/routes/app_router.dart';
import 'package:gobabi/core/constants/app_colors.dart';
import 'package:gobabi/core/services/location_service.dart';

import '../../../app/theme/app_text_styles.dart';

class LocationPermissionScreen extends StatefulWidget {
  const LocationPermissionScreen({super.key});

  @override
  State<LocationPermissionScreen> createState() =>
      _LocationPermissionScreenState();
}

class _LocationPermissionScreenState extends State<LocationPermissionScreen> {
  Future<void> _requestLocationPermission() async {
    final permission = await LocationService.requestLocationPermission();
    // Navigation après autorisation
    if (context.mounted) {
      Navigator.of(context).pushReplacementNamed(AppRouter.homeScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FD),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const Spacer(),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF2EEFC),
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(36),
                child: Icon(
                  TablerIcons.map_pin_filled,
                  color: const Color(0xFFF2994A),
                  size: 64,
                ),
              ),
              const SizedBox(height: 27),
              Text(
                "Autoriser l’application à utiliser\nla localisation",
                textAlign: TextAlign.center,
                style: AppTextStyles.textTheme.titleMedium!.copyWith(
                  color: AppColors.primaryLight,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _requestLocationPermission,
                  child: const Text("Autoriser"),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).pushReplacementNamed(AppRouter.homeScreen);
                    // Action ignorer
                  },
                  child: Text("Ignorer"),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
