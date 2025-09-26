import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../viewmodels/course_provider.dart';

class CourseInputCard extends StatefulWidget {
  final TextEditingController? destinationController;
  final TextEditingController? pickupController;
  final VoidCallback? onMapTap;
  final bool? noFieldActive; // <-- Ajout du paramètre

  const CourseInputCard({
    super.key,
    this.destinationController,
    this.pickupController,
    this.onMapTap,
    this.noFieldActive = false, // <-- Valeur par défaut
  });

  @override
  State<CourseInputCard> createState() => _CourseInputCardState();
}

class _CourseInputCardState extends State<CourseInputCard>
    with SingleTickerProviderStateMixin {
  String? activeField;
  final FocusNode destinationFocusNode = FocusNode();
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    if (widget.noFieldActive!) {
      activeField = null;
    } else {
      activeField = "destination";
      WidgetsBinding.instance.addPostFrameCallback((_) {
        destinationFocusNode.requestFocus();
        _fadeController.forward();
      });
    }
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );
  }

  @override
  void dispose() {
    destinationFocusNode.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant CourseInputCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (activeField == "destination") {
      _fadeController.forward();
    } else {
      _fadeController.reverse();
    }
  }

  void _onDestinationFocus(bool hasFocus) {
    setState(() {
      activeField = hasFocus ? "destination" : null;
      if (hasFocus) {
        _fadeController.forward();
      } else {
        _fadeController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final courseProvider = Provider.of<CourseProvider>(context);

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.grey.shade300),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(TablerIcons.current_location, color: AppColors.primaryLight),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Prise en charge",
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: AppColors.primaryLight,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Focus(
                      onFocusChange: (hasFocus) {
                        if (hasFocus) {
                          setState(() => activeField = "pickup");
                        }
                      },
                      child: TextField(
                        controller: widget.pickupController,
                        enabled: !widget.noFieldActive!,
                        style: Theme.of(context).textTheme.bodyMedium,
                        decoration: InputDecoration(
                          hintStyle: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(color: Colors.grey[700]),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                          hintText: courseProvider.departureAddress,
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (activeField == "pickup" && !widget.noFieldActive!)
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Material(
                      color: AppColors.primaryLight.withValues(alpha: 0.07),
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: widget.onMapTap,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            TablerIcons.map,
                            color: AppColors.primaryLight,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Divider(color: Colors.grey.shade200, thickness: 1),
          // Destination
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(TablerIcons.navigation, color: AppColors.primaryLight),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Destination",
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: AppColors.primaryLight,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Focus(
                      onFocusChange: _onDestinationFocus,
                      child: TextField(
                        controller: widget.destinationController,
                        focusNode: destinationFocusNode,
                        enabled: !widget.noFieldActive!,
                        style: Theme.of(context).textTheme.bodyMedium,
                        decoration: InputDecoration(
                          hintStyle: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(color: Colors.grey[700]),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                          hintText:
                              courseProvider.destinationAddress ??
                              "Où allons-nous ?",
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (activeField == "destination" && !widget.noFieldActive!)
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Material(
                    color: AppColors.primaryLight.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: widget.onMapTap,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(
                          TablerIcons.map,
                          color: AppColors.primaryLight,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
