import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:gobabi/core/constants/app_colors.dart';
import 'package:photo_manager/photo_manager.dart';

import 'loading_dialog.dart';

class GalleryPickerSheet extends StatefulWidget {
  final void Function(AssetEntity?) onValidate;
  final VoidCallback onCancel;

  const GalleryPickerSheet({
    super.key,
    required this.onValidate,
    required this.onCancel,
  });

  @override
  State<GalleryPickerSheet> createState() => _GalleryPickerSheetState();
}

class _GalleryPickerSheetState extends State<GalleryPickerSheet> {
  List<AssetEntity> images = [];
  AssetEntity? selected;

  @override
  void initState() {
    super.initState();
    _fetchImages();
  }

  Future<void> _fetchImages() async {
    final PermissionState ps = await PhotoManager.requestPermissionExtend();
    if (!ps.isAuth) return;

    final List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
      type: RequestType.image,
      onlyAll: true,
    );
    final List<AssetEntity> media = await albums.first.getAssetListPaged(
      page: 0,
      size: 60,
    );
    setState(() {
      images = media;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        color: Theme.of(context).colorScheme.surface,
      ),
      padding: const EdgeInsets.only(top: 24, left: 12, right: 12, bottom: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Choisir dans la galerie",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.primaryLight,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 260,
            child:
                images.isEmpty
                    ? const Center(child: LoadingDialog())
                    : GridView.builder(
                      itemCount: images.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                          ),
                      itemBuilder: (context, index) {
                        final img = images[index];
                        return GestureDetector(
                          onTap: () => setState(() => selected = img),
                          child: FutureBuilder<Uint8List?>(
                            future: img.thumbnailDataWithSize(
                              const ThumbnailSize(200, 200),
                            ),
                            builder: (context, snapshot) {
                              final bytes = snapshot.data;
                              final child =
                                  bytes != null
                                      ? Image.memory(bytes, fit: BoxFit.cover)
                                      : Container(color: Colors.grey[300]);
                              return Stack(
                                fit: StackFit.expand,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: child,
                                  ),
                                  if (selected == img)
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.black26,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: Color(0xFF6C4EE3),
                                          width: 3,
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
                        );
                      },
                    ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: widget.onCancel,
                  child: const Text("Annuler"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed:
                      selected != null
                          ? () => widget.onValidate(selected)
                          : null,
                  child: const Text("Choisir"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
