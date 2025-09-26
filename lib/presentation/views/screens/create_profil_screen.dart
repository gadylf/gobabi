import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/app/theme/app_text_styles.dart';
import 'package:gobabi/core/constants/app_colors.dart';
import 'package:photo_manager/photo_manager.dart';
import '../../../app/routes/app_router.dart';
import '../../../core/utils/take_photo.dart';
import '../widgets/add_photo_sheet.dart';
import '../widgets/bottom_sheet_utils.dart';
import '../widgets/loading_dialog.dart';

class CreateProfilScreen extends StatefulWidget {
  const CreateProfilScreen({super.key});

  @override
  State<CreateProfilScreen> createState() => _CreateProfilScreenState();
}

class _CreateProfilScreenState extends State<CreateProfilScreen> {
  File? _profileImage;

  void _onTakePhoto(BuildContext context) async {
    final file = await takePhoto(context);
    if (file != null) {
      setState(() {
        _profileImage = file;
      });
    }
  }

  void _onGalleryPick(AssetEntity? asset) async {
    if (asset != null) {
      final file = await asset.file;
      if (file != null) {
        setState(() {
          _profileImage = file;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Bouton "Passez cette étape"
                Align(
                  alignment: Alignment.topRight,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacementNamed(
                        AppRouter.locationPermissionScreen,
                      );
                    },
                    child: Text("Passez cette étape"),
                  ),
                ),
                const SizedBox(height: 16),
                // Titre
                Text(
                  "Créer votre profil",
                  style: AppTextStyles.textTheme.titleMedium!.copyWith(
                    color: AppColors.primaryLight,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                // Sous-titre
                Text(
                  "Ne vous inquiétez pas, vous seul(e) pouvez accéder à vos données personnelles. Personne d'autre ne pourra les consulter.",
                  style: AppTextStyles.textTheme.bodySmall!.copyWith(
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                // Avatar avec bouton
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      radius: 56,
                      backgroundColor: const Color(0xFFF2EEFC),
                      backgroundImage:
                          _profileImage != null
                              ? FileImage(_profileImage!)
                              : null,
                      child:
                          _profileImage == null
                              ? Icon(
                                TablerIcons.user,
                                color: const Color(0xFFF2994A),
                                size: 64,
                              )
                              : null,
                    ),
                    Positioned(
                      bottom: 5,
                      right: 5,
                      child: GestureDetector(
                        onTap: () {
                          showAppBottomSheet(
                            context: context,
                            builder: (context) {
                              return AddPhotoSheet(
                                onTakePhoto: () async {
                                  _onTakePhoto(context);
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) => const LoadingDialog(),
                                  );
                                  await Future.delayed(
                                    const Duration(seconds: 5),
                                  );
                                  if (context.mounted) {
                                    Navigator.pop(context);
                                  }
                                },
                                onGalleryPick: (asset) {
                                  _onGalleryPick(asset);
                                  Navigator.of(context).pop();
                                },
                                parentContext: context,
                              );
                            },
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            TablerIcons.photo_edit,
                            color: AppColors.primaryLight,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 36),
                // Formulaire
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Nom & prénoms",
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Colors.grey[800],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    TextFormField(
                      decoration: InputDecoration(hintText: "César KASSI"),
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Genre",
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Colors.grey[800],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      decoration: InputDecoration(hintText: "Sélectionnez"),
                      items: const [
                        DropdownMenuItem(value: "Homme", child: Text("Homme")),
                        DropdownMenuItem(value: "Femme", child: Text("Femme")),
                        DropdownMenuItem(value: "Autre", child: Text("Autre")),
                      ],
                      onChanged: (value) {},
                    ),
                    const SizedBox(height: 18),
                    Text(
                      "Adresse email",
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Colors.grey[800],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    TextFormField(
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      decoration: InputDecoration(
                        hintText: "username@domaine.com",
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 36),
                // Bouton enregistrer
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacementNamed(
                        AppRouter.locationPermissionScreen,
                      );
                    },
                    child: const Text("Enregistrer"),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
