import 'package:amcen_app/utils/constant/colors.dart';
import 'package:amcen_app/utils/constant/image_string.dart';
import 'package:amcen_app/utils/constant/size.dart';
import 'package:amcen_app/utils/constant/text_string.dart';
import 'package:flutter/material.dart';

class AMainContent extends StatelessWidget {
  const AMainContent({
    super.key,
    required this.imgWidth,
    required this.imgHeight,
  });

  final double imgWidth;
  final double imgHeight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(ASizes.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  AImages.mainUpdate,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
                ),
              ),
  
          // const SizedBox(height: ASizes.lg),

          DetailsCard(),
        ],
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  const _DetailItem({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        // color: AColors.white,
        borderRadius: BorderRadius.circular(12),
       
      ),
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold, fontSize: ASizes.sm),
          ),
          const SizedBox(height: 2),
          Text(title, style: Theme.of(context).textTheme.labelSmall),
        ],
      ),
    );
  }
}

class DetailsCard extends StatefulWidget {
  const DetailsCard({super.key});

  @override
  State<DetailsCard> createState() => _DetailsCardState();
}

class _DetailsCardState extends State<DetailsCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AColors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          _DetailItem(value: ATexts.waterLevel, title: ATexts.detailWater),
          _DetailItem(value: ATexts.tideStatus, title: ATexts.detailTideHigh),
          _DetailItem(value: ATexts.weaTher, title: ATexts.weaTherDetails),
        ],
      ),
    );
  }
}
