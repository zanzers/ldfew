import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/string_extensions.dart';
import 'package:amcen_app/common/style/spacing_style.dart';
import 'package:amcen_app/common/widget/form_divider.dart';
import 'package:amcen_app/common/widget/social_buttons.dart';
import 'package:amcen_app/features/authentication/screen/login.widgets/login_form.dart';
import 'package:amcen_app/features/authentication/screen/login.widgets/login_header.dart';
import 'package:amcen_app/utils/constant/size.dart';
import 'package:amcen_app/utils/constant/text_string.dart';
import 'package:amcen_app/utils/helpers/helper_functions.dart';





class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = AHelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: ASpacingStyle.paddingWithAppBarHeight,
          child: Column(
            children: [
              //  logo, title and sibtitle
              ALoginHaeder(dark: dark),

              //  Login Form
              ALoginForm(),

              // Diveder
              ADivider(diverderText: ATexts.orSignInWith.capitalize!,),
              const SizedBox(height: ASizes.spaceBtwSections),

              // Footer
              ASocialButton(),


            ],
          ),
        ),
      ),
    );
  }
}
