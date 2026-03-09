import 'package:amcen_app/utils/constant/text_string.dart';
import 'package:amcen_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ASettings extends StatelessWidget {
  const ASettings({super.key});

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(ATexts.logOut),
        content: const Text(ATexts.logOutMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(ATexts.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Lougout
            },
            child: const Text(
              ATexts.logOut,
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = AHelperFunctions.isDarkMode(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ATexts.setting,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            Expanded(
              child: ListView(
                children: [
                  _SettingsTile(
                    icon: Icons.person_outline,
                    title: ATexts.account,
                    onTap: () {
                      // Account Page
                    },
                  ),

                  SwitchListTile(
                    value: dark,
                    onChanged: (value) {
                      // DarkMode change
                    },
                    secondary: const Icon(Icons.dark_mode_outlined),
                    title: const Text(ATexts.dark),
                  ),

                  _SettingsTile(
                    icon: Icons.help_outline,
                    title: ATexts.help,
                    onTap: () {
                      // Help Screen
                    },
                  ),

                  _SettingsTile(
                    icon: Icons.logout,
                    title: ATexts.logOut,
                    onTap: () {
                      _showLogoutDialog(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? textColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: TextStyle(color: textColor)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
