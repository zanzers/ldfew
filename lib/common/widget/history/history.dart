import 'package:amcen_app/common/widget/history/history_update.dart';
import 'package:amcen_app/common/widget/recent_update/recent_update.dart';
import 'package:amcen_app/utils/constant/text_string.dart';
import 'package:flutter/material.dart';

class AHistorySection extends StatelessWidget {
  const AHistorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        
            ARecentUpdate(
              title: ATexts.history, 
              onSeeAll: null,
              ),
              const SizedBox(height: 16),
        
              history_update(),
          ],
        ),
      ),
    );
  }
}

