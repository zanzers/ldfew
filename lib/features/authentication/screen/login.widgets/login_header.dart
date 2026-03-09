import 'package:flutter/material.dart';
import 'package:amcen_app/utils/constant/image_string.dart';
import 'package:amcen_app/utils/constant/size.dart';
import 'package:amcen_app/utils/constant/text_string.dart';

class ALoginHaeder extends StatelessWidget {
  const ALoginHaeder({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(
          height: 150,
          image: AssetImage(
            dark ? AImages.lightApplogo : AImages.lightApplogo,
          ),
        ),
        Text(
          ATexts.loginTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: ASizes.sm),
        Text(
          ATexts.loginSubTitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
