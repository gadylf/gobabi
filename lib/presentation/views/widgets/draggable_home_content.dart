import 'dart:io';
import 'package:flutter/material.dart';
import 'home_content.dart';

class DraggableHomeContent extends StatelessWidget {
  final File? profileImage;
  final Function(File)? onTakePhoto;
  final Function(dynamic)? onGalleryPick;

  const DraggableHomeContent({
    super.key,
    this.profileImage,
    this.onTakePhoto,
    this.onGalleryPick,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.52,
      minChildSize: 0.52,
      maxChildSize: 0.9,
      expand: true,
      builder: (context, scrollController) {
        return HomeContent(
          profileImage: profileImage,
          onTakePhoto: onTakePhoto,
          onGalleryPick: onGalleryPick,
          scrollController: scrollController,
        );
      },
    );
  }
}
