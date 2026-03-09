import 'package:amcen_app/utils/constant/colors.dart';
import 'package:amcen_app/utils/constant/text_string.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ARecentUpdate extends StatelessWidget {
  const ARecentUpdate({super.key, required this.title, this.onSeeAll});

  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
          ),

          if(onSeeAll != null)
            InkWell(
              onTap: onSeeAll,
              child: Padding(
                padding:
                  const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Text(
                  ATexts.seeAll,
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(color: AColors.primaryColor),
                ),
              )
            )
          
        ],
      ),
    );
  }
}

class UpdateCard extends StatelessWidget {
  const UpdateCard({
    super.key,
    required this.imgPath,
    required this.location,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.onTap,
    this.imgWidth = 220.0,
    this.imgHeight = 120.0,
  });

  final String imgPath;
  final String location;
  final String date;
  final String status;
  final Color statusColor;
  final VoidCallback onTap;
  final double imgWidth;
  final double imgHeight;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AColors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  imgPath,
                  width: imgWidth,
                  height: imgHeight,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Location
                    Row(
                      children: [
                        const Icon(
                          Iconsax.location,
                          size: 16,
                          color: AColors.primaryColor,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            location,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    /// Date
                    Row(
                      children: [
                        const Icon(
                          Iconsax.calendar_1,
                          size: 16,
                          color: AColors.grey,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            date,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    /// Status
                    Row(
                      children: [
                        Icon(Iconsax.warning_2, size: 16, color: statusColor),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            status,
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(
                                  color: statusColor,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
