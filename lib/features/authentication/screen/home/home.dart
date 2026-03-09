import 'package:amcen_app/common/widget/appbar/appbar.dart';
import 'package:amcen_app/common/widget/main/main_content.dart';
import 'package:amcen_app/common/widget/recent_update/recent_update.dart';
import 'package:amcen_app/utils/constant/image_string.dart';
import 'package:amcen_app/utils/constant/text_string.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      /// 🔹 AppBar goes here
      appBar: AAppBar(
        selectedLocation: ATexts.location1,
        onLocationTap: () {},
        onNotificationTap: () {},
        onThemeToggle: () {},
      ),

      /// 🔹 Main Content goes here
      body: SingleChildScrollView(
        child: Column(
          children: [

            const AMainContent(
              imgWidth: double.infinity,
              imgHeight: 280,
            ),

            const SizedBox(height: 24),

            ARecentUpdate(
              title: ATexts.recentUpdate,
              onSeeAll: () {},
              ),

              const SizedBox(height: 16),

              UpdateCard(
                imgPath: AImages.recentImg,
                location: ATexts.tempLocation, 
                date: ATexts.tempDate, 
                status: ATexts.tempRed, 
                statusColor: Colors.red,
                onTap: () {},
                ),
              UpdateCard(
                imgPath: AImages.recentImg,
                location: ATexts.tempLocation, 
                date: ATexts.tempDate, 
                status: ATexts.tempYellow, 
                statusColor: Colors.yellow,
                onTap: () {},
                ),

          ],
        ),
      ),
    );
  }
}