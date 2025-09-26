import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/core/constants/app_colors.dart';

class ProfilePhotoSheet extends StatelessWidget {
  final String username;
  final File? imageFile;
  final String defaultAsset;
  final VoidCallback onSelectGallery;
  final VoidCallback onShare;
  final VoidCallback onIgnore;

  const ProfilePhotoSheet({
    super.key,
    required this.username,
    required this.imageFile,
    required this.defaultAsset,
    required this.onSelectGallery,
    required this.onShare,
    required this.onIgnore,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Photo de profil",
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: AppColors.primaryLight,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          CircleAvatar(
            radius: 44,
            backgroundImage:
                imageFile != null
                    ? FileImage(imageFile!)
                    : AssetImage(defaultAsset) as ImageProvider,
          ),
          const SizedBox(height: 20),
          Text(
            username,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: AppColors.primaryLight),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ProfileActionButton(
                icon: TablerIcons.pencil,
                label: "Sélectionnez\n dans la galerie",
                onTap: onSelectGallery,
              ),
              const SizedBox(width: 30),
              _ProfileActionButton(
                icon: TablerIcons.share,
                label: "Partager",
                onTap: onShare,
              ),
            ],
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(onPressed: onIgnore, child: Text("Ignorer")),
          ),
        ],
      ),
    );
  }
}

class _ProfileActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ProfileActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: Colors.grey[500], size: 25),
          const SizedBox(height: 8),
          SizedBox(
            //width: 80,
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodySmall!.copyWith(color: Colors.grey[500]),
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
