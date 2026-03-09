import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/utils.dart';
import 'package:amcen_app/common/widget/form_divider.dart';
import 'package:amcen_app/common/widget/social_buttons.dart';
import 'package:amcen_app/navigation_menu.dart';
import 'package:amcen_app/utils/constant/colors.dart';
import 'package:amcen_app/utils/constant/size.dart';
import 'package:amcen_app/utils/constant/text_string.dart';
import 'package:iconsax/iconsax.dart';
import 'package:amcen_app/utils/helpers/helper_functions.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = AHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(ASizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                ATexts.createAccount,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: ASizes.spaceBtwSections),
              // Form
              Form(
                child: Column(
                  children: [
                    // Username
                    TextFormField(
                      expands: false,
                      decoration: const InputDecoration(
                        labelText: ATexts.username,
                        prefixIcon: Icon(Iconsax.user_edit),
                      ),
                    ),
                    const SizedBox(height: ASizes.spaceBtwInputFields),

                    // Email
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: ATexts.email,
                        prefixIcon: Icon(Iconsax.direct),
                      ),
                    ),
                    const SizedBox(height: ASizes.spaceBtwInputFields),

                    // Password
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: ATexts.password,
                        prefixIcon: Icon(Iconsax.password_check),
                        suffixIcon: Icon(Iconsax.eye_slash),
                      ),
                    ),
                    const SizedBox(height: ASizes.spaceBtwInputFields),

                    // Confirm Password
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: ATexts.confirmPassword,
                        prefixIcon: Icon(Iconsax.password_check),
                        suffixIcon: Icon(Iconsax.eye_slash),
                      ),
                    ),
                    const SizedBox(height: ASizes.spaceBtwInputFields),

                    // terms&Conditions
                    Row(
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: Checkbox(value: true, onChanged: (value) {})),
                          const SizedBox(width: ASizes.spaceBtwItems),
                          Text.rich(
                            TextSpan(children: [
                              TextSpan(text: '${ATexts.aggree} ', style: Theme.of(context).textTheme.bodySmall),
                              TextSpan(text: '${ATexts.privacyPolicy} ', style: Theme.of(context).textTheme.bodyMedium!.apply(
                                color: dark ? AColors.white : AColors.primaryColor,
                                decoration: TextDecoration.underline,
                                decorationColor: dark ? AColors.white : AColors.primaryColor,
                              )),
                              TextSpan(text: '${ATexts.and} ', style: Theme.of(context).textTheme.bodySmall),

                              TextSpan(text: '${ATexts.termsofUse} ', style: Theme.of(context).textTheme.bodyMedium!.apply(
                                color: dark ? AColors.white : AColors.primaryColor,
                                decoration: TextDecoration.underline,
                                decorationColor: dark ? AColors.white : AColors.primaryColor,
                              )),
                              ]
                          ))
                      ],
                    ),
                    const SizedBox(height: ASizes.spaceBtwSections,),

                    // SignUP
                    SizedBox(width:  double.infinity, child: ElevatedButton(onPressed:  () => Get.to(() => const NavigationMenu()), child: const Text(ATexts.createAccount)),)
                  ],
                ),
              ),
              const SizedBox(height: ASizes.spaceBtwSections,),
              // divider
              ADivider(diverderText: ATexts.orSignUpWith.capitalize!),
              const SizedBox(height: ASizes.spaceBtwSections,),

              // Social Button
              const ASocialButton(),
              const SizedBox(height: ASizes.spaceBtwSections,),
            ],
          ),
        ),
      ),
    );
  }
}
