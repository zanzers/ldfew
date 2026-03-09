import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:iconsax/iconsax.dart';
import 'package:amcen_app/features/authentication/screen/signup.widgets/signup.dart';
import 'package:amcen_app/utils/constant/size.dart';
import 'package:amcen_app/utils/constant/text_string.dart';




class ALoginForm extends StatelessWidget {
  const ALoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: ASizes.spaceBtwSections),
        child: Column(
          children: [
            // Email
            TextFormField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.user),
                labelText: ATexts.email,
              ),
            ),
            
            const SizedBox(height: ASizes.spaceBtwInputFields),
        
            // Password
            TextFormField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.password_check),
                labelText: ATexts.password,
                suffixIcon: Icon(Iconsax.eye_slash),
              ),
            ),
            const SizedBox(height: ASizes.spaceBtwInputFields / 2),
        
            // Remember me and forgot password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Remember me
                Row(
                  children: [
                    Checkbox(value: true, onChanged: (value) {}),
                    const Text(ATexts.rememberMe),
                  ],
                ),
                // Forget password
                TextButton(
                  onPressed: () {},
                  child: const Text(ATexts.forgotPassword),
                ),
              ],
            ),
            const SizedBox(height: ASizes.spaceBtwSections),
        
            // Sign in button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () {}, child: const Text(ATexts.signIn))),
            const SizedBox(height: ASizes.spaceBtwItems),
            // createAccount button
            SizedBox(
              width: double.infinity, 
              child: OutlinedButton(onPressed: () => Get.to(() => const SignUpScreen()), child: const Text(ATexts.createAccount))),
          ],
        ),
      ),
    );
  }
}


