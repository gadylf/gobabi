import 'dart:io';
import 'package:flutter/material.dart';
import 'package:gobabi/core/constants/app_colors.dart';
import 'package:gobabi/presentation/views/widgets/profile_avatar.dart';
import 'package:gobabi/presentation/views/widgets/profile_photo_sheet.dart';
import 'package:gobabi/presentation/views/widgets/position_sheet.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import '../../../app/routes/app_router.dart';
import '../widgets/add_photo_sheet.dart';
import '../widgets/bottom_sheet_utils.dart';
import '../widgets/loading_dialog.dart';
import '../../../core/utils/take_photo.dart';
import 'save_position_sheet.dart';

final List<Map<String, String>> savedAddresses = [
  {
    "label": "Domicile",
    "address": "Rue G37, 483 Cocody, Abidjan",
    "icon": "home",
  },
  {
    "label": "Travail",
    "address": "Immeuble Alpha, Plateau, Abidjan",
    "icon": "building-skyscraper",
  },
  {
    "label": "École",
    "address": "Lycée Moderne, Yopougon, Abidjan",
    "icon": "school",
  },
];

IconData _getIcon(String? icon) {
  switch (icon) {
    case 'home':
      return TablerIcons.home;
    case 'building-skyscraper':
      return TablerIcons.building_skyscraper;
    case 'school':
      return TablerIcons.school;
    default:
      return TablerIcons.map_pin;
  }
}

class HomeContent extends StatelessWidget {
  final File? profileImage;
  final Function(File)? onTakePhoto;
  final Function(dynamic)? onGalleryPick;
  final ScrollController? scrollController;

  const HomeContent({
    super.key,
    this.profileImage,
    this.onTakePhoto,
    this.onGalleryPick,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Profil et position
            Row(
              children: [
                ProfileAvatar(
                  imageFile: profileImage,
                  defaultAsset: 'assets/images/avatar.png',
                  onTap: () {
                    showDialog(
                      context: context,
                      builder:
                          (context) => Dialog(
                            insetPadding: const EdgeInsets.all(8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: ProfilePhotoSheet(
                              imageFile: profileImage,
                              username: "Gadylf",
                              defaultAsset: 'assets/images/avatar.png',
                              onSelectGallery: () async {
                                await showAppBottomSheet(
                                  context: context,
                                  builder: (context) {
                                    return AddPhotoSheet(
                                      onGalleryPick: (asset) async {
                                        if (onGalleryPick != null) {
                                          onGalleryPick!(asset!);
                                        }
                                      },
                                      onTakePhoto: () {
                                        takePhoto(context).then((file) async {
                                          if (onTakePhoto != null &&
                                              file != null) {
                                            onTakePhoto!(file);
                                            showDialog(
                                              context: context,
                                              barrierDismissible: false,
                                              builder:
                                                  (context) =>
                                                      const LoadingDialog(),
                                            );
                                            await Future.delayed(
                                              const Duration(seconds: 5),
                                            ).then((value) {
                                              if (context.mounted) {
                                                Navigator.pop(context);
                                              }
                                            });
                                          }
                                        });
                                      },
                                      parentContext: context,
                                    );
                                  },
                                );

                                // Logique pour sélectionner une photo depuis la galerie
                              },
                              onShare: () {},
                              onIgnore: () {
                                Navigator.pop(context);
                              },
                            ),
                          ),
                    );
                  },
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "Gadylf",
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: AppColors.primaryLight,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder:
                          (context) =>
                              DraggablePositionSheet(child: PositionSheet()),
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        "Ma position",
                        style: Theme.of(context).textTheme.bodySmall!,
                      ),
                      const SizedBox(width: 10),
                      Icon(
                        TablerIcons.current_location,
                        color: Theme.of(context).colorScheme.onPrimary,
                        size: 22,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            // Météo
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  colors: [Color(0xFFA9DEFE), Color(0xFF54BDFF)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "26 °C",
                        style: Theme.of(
                          context,
                        ).textTheme.titleLarge!.copyWith(color: Colors.white),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Généralement clair",
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Image.asset(
                    'assets/images/cloudy.png',
                    width: 55,
                    height: 55,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Où allons nous ?",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: AppColors.primaryLight,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Grille dynamique : Destination + adresses enregistrées
            GridView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.only(top: 10, bottom: 24),
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 2 + savedAddresses.length, // 1 pour Destination
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return InkWell(
                    onTap: () {
                      Navigator.of(
                        context,
                      ).pushNamed(AppRouter.destinationScreen);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            TablerIcons.search,
                            color: Colors.white,
                            size: 28,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Destination",
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Entrez une adresse",
                            style: Theme.of(context).textTheme.bodySmall!
                                .copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (index == 1 + savedAddresses.length) {
                  return GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        builder:
                            (context) => DraggablePositionSheet(
                              child: SavePositionSheet(),
                            ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            TablerIcons.circle_plus_filled,
                            color: Colors.grey[400],
                            size: 32,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Créer un raccourci",
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "Enregistrer une adresse",
                            style: Theme.of(context).textTheme.bodySmall!,
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  final address = savedAddresses[index - 1];
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primaryLight,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.primaryLight,
                          radius: 22,
                          child: Icon(
                            _getIcon(address["icon"]),
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          address["label"]!,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(
                            color: AppColors.primaryLight,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.primaryLight,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          address["address"]!,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall!
                              .copyWith(fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  );
                }
              },
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
