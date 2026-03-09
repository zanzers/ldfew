import 'package:amcen_app/common/widget/recent_update/recent_update.dart';
import 'package:amcen_app/utils/constant/colors.dart';
import 'package:amcen_app/utils/constant/image_string.dart';
import 'package:amcen_app/utils/constant/text_string.dart';
import 'package:flutter/material.dart';


class history_update extends StatelessWidget {
  const history_update({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return UpdateCard(
      imgPath: AImages.recentImg, 
      location: ATexts.tempLocation, 
      date: ATexts.tempDate, 
      status: ATexts.tempRed, 
      statusColor: AColors.warning, 
      onTap: (){},
      );
  }
}