import 'package:amcen_app/common/widget/history/history.dart';
import 'package:amcen_app/common/widget/report/report.dart';
import 'package:amcen_app/common/widget/settings/settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:amcen_app/features/authentication/screen/home/home.dart';
import 'package:amcen_app/utils/constant/colors.dart';
import 'package:amcen_app/utils/helpers/helper_functions.dart';



class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final darkMode = AHelperFunctions.isDarkMode(context);

    return Scaffold(
      bottomNavigationBar: Obx(
        () => NavigationBar(
          height: 60,
          elevation: 0,
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index) =>
              controller.selectedIndex.value = index,
          backgroundColor: darkMode ? AColors.black : Colors.white,
          indicatorColor: darkMode ? AColors.white.withOpacity(0.1) : AColors.black.withOpacity(0.1), 

          labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,

          destinations: const [
            NavigationDestination(icon: Icon(Iconsax.home), 
            label: ''),
            NavigationDestination(icon: Icon(Iconsax.clock),
             label: ''),
            NavigationDestination(
              icon: Icon(Iconsax.document_text),
              label: '',
            ),
            NavigationDestination(
              icon: Icon(Iconsax.setting),
              label: '',
            ),
          ],
        ),
      ),

      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const AHistorySection(),
    const AReport(),
    const ASettings(),
  ];
}
