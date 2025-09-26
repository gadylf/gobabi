import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/core/constants/app_colors.dart';
import 'package:gobabi/presentation/views/widgets/gallery_picker_sheet.dart';
import 'package:photo_manager/photo_manager.dart';

import 'loading_dialog.dart';

class AddPhotoSheet extends StatelessWidget {
  final VoidCallback onTakePhoto;
  final Function(AssetEntity?) onGalleryPick;
  final BuildContext parentContext;

  const AddPhotoSheet({
    super.key,
    required this.onTakePhoto,
    required this.onGalleryPick,
    required this.parentContext,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Ajouter une photo",
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primaryLight,
              ),
            ),
            const SizedBox(height: 24),
            ListTile(
              leading: Icon(
                TablerIcons.camera,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              title: Text(
                "Prendre une photo",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              onTap: () {
                Navigator.of(context).pop();
                onTakePhoto();
              },
            ),
            ListTile(
              leading: Icon(
                TablerIcons.photo_square_rounded,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              title: Text(
                "Choisir dans la galerie",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              onTap: () {
                Navigator.of(context).pop();
                showModalBottomSheet(
                  context: parentContext,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),
                  builder: (context) {
                    return GalleryPickerSheet(
                      onValidate: (asset) async {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) => const LoadingDialog(),
                        );
                        await Future.delayed(const Duration(seconds: 5));
                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                        Navigator.of(context).pop();
                        onGalleryPick(asset);
                      },
                      onCancel: () => Navigator.of(context).pop(),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text("Annuler"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
