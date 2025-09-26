import 'dart:io';
import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final File? imageFile;
  final String defaultAsset;
  final VoidCallback onTap;

  const ProfileAvatar({
    super.key,
    required this.imageFile,
    required this.defaultAsset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 28,
        backgroundImage:
            imageFile != null
                ? FileImage(imageFile!)
                : AssetImage(defaultAsset) as ImageProvider,
      ),
    );
  }
}
