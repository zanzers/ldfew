import 'package:amcen_app/utils/constant/colors.dart';
import 'package:amcen_app/utils/constant/size.dart';
import 'package:amcen_app/utils/constant/text_string.dart';
import 'package:amcen_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class AAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AAppBar({
    super.key,
    this.onLocationTap,
    this.onNotificationTap,
    this.onThemeToggle,
    this.selectedLocation = "Sicsican",
  });

  final VoidCallback? onLocationTap;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onThemeToggle;
  final String selectedLocation;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // backgroundColor: Colors.red.withOpacity(0.2),
      automaticallyImplyLeading: false,
      titleSpacing: 0,

      title: Padding(
      padding: const EdgeInsets.fromLTRB(
        ASizes.md,
        0,
        ASizes.md,
        8,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          /// LEFT SIDE (Two-line location)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Text(
                ATexts.setLocation,
                style: Theme.of(context).textTheme.labelSmall,
              ),

              const SizedBox(height: 2),

              Row(
                children: [
                  const Icon(
                    Iconsax.location,
                    size: 20,
                    color: AColors.warning,
                  ),

                  const SizedBox(width: 8),

                  InkWell(
                    onTap: onLocationTap,
                    borderRadius: BorderRadius.circular(6),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          selectedLocation,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium!
                              .copyWith(
                                fontWeight: FontWeight.w600,
                                height: 1.0,
                              ),
                        ),
                        const SizedBox(width: 4),
                        // const Icon(Iconsax.arrow_down_1, size: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          /// RIGHT SIDE (Vertically centered bell)
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: onNotificationTap,
            icon: const Icon(Iconsax.notification),
          ),
        ],
      ),
    ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AHelperFunctions.getAppBarHeight());
}
