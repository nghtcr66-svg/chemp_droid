import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nuikit/models/onboarding_model.dart';
import 'package:nuikit/nuikit.dart';

import 'package:nuikit/widgets/custominput_widget.dart';

import 'package:nuikit/widgets/custom_field_widget.dart';

import 'package:nuikit/widgets/password_field_widget.dart';
import 'package:nuikit/widgets/connect_with_widget.dart';






import '../page_route/page_route.dart';

@RoutePage()
class LoginScreen extends StatelessWidget{
  LoginScreen({super.key});









  @override
  Widget build(BuildContext context) {


    final form_data = OnboardingModel(
        text_title: 'Welcome Back!',
        text_desc: 'Hi, Kindly login to continue battle',
        button_widget: Container(
          width: 224,
          height: 58,
          child: ElevatedButton(
              onPressed: (){context.router.push(LandingRoute());},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.Accent,
                foregroundColor: AppColors.White,
                //
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 10.0
                ),
                elevation: 0,
              ),
              child: Text(
                  'Let’s Combat!',
                  style: AppTypography.MainPoppins.copyWith(color: AppColors.White, fontWeight: FontWeight.bold)
              )
          ),
        ),
        picture_path: 'packages/nuikit/assets/images/5.png');



    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              child: Padding(
                padding: EdgeInsetsGeometry.only(
                  top: 28.0,
                ),
                child: Image.asset(form_data.picture_path),
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.only(
                left:  52,
                top: 36.0,
              ),
              child: Text(
                  form_data.text_title,
                  textAlign: TextAlign.center,
                  style: AppTypography.TittlePoppins.copyWith(fontSize: 22)
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.only(
                left: 52,
                top: 36.0,
              ),
              child: Text(
                  form_data.text_desc,
                  textAlign: TextAlign.center,
                  style: AppTypography.MainPoppins
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.only(
                  top: 50,
                  left: 52,
                  right: 60
              ),
              child: CustominputWidget(
                  text_hint: 'Email',
                  controller: TextEditingController()
              ),
            ),
            Padding(
                padding: EdgeInsetsGeometry.only(
                    top: 19,
                    left: 52,
                    right: 60
                ),
                child: CustominputWidget(
                    controller: TextEditingController(),
                    text_hint: 'Password',
                    obscureText: true,
                )
            ),
            Align(
              alignment: AlignmentGeometry.centerEnd,
              child: Padding(
                  padding: EdgeInsetsGeometry.only(
                      right: 60
                  ),
                  child: InkWell(
                    onTap: (){},
                    child: Text(
                        'Forgot Password?',
                        style: AppTypography.NormalPoppins
                    ),
                  )
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.only(
                  left: 16,
                  right: 16,
                  top: 16
              ),
              child: Center(child: form_data.button_widget),
            ),
            Padding(
              padding: EdgeInsetsGeometry.only(
                  left: 25,
                  right: 25,
                  top: 14
              ),
              child: Center(
                child: Text(
                    'Connect With',
                    textAlign: TextAlign.center,
                    style: AppTypography.TittlePoppins
                ),
              ),
            ),
            // Padding(
            //   padding: EdgeInsetsGeometry.symmetric(
            //       horizontal: 140,
            //       vertical: 13
            //   ),
            //   child: Center(
            //     child: Row(
            //       children: [
            //         Connectwithwidget(
            //             width: 35,
            //             height: 34,
            //             color: Colors.redAccent,
            //             icon: Text(
            //               'G+',
            //               style: TextStyle(
            //                   color: Colors.white
            //               ),
            //             ),
            //             onTap: (){}
            //         ),
            //         Padding(padding: EdgeInsetsGeometry.symmetric(
            //             horizontal: 10
            //         )
            //         ),
            //         Connectwithwidget(
            //             width: 35,
            //             height: 34,
            //             color: Color(0xFF2672CB),
            //             icon: Text(
            //               'f',
            //               style: TextStyle(
            //                   color: Colors.white
            //               ),
            //             ),
            //             onTap: (){}
            //         )
            //       ],
            //     ),
            //   ),
            // ),
            Padding(
              padding: EdgeInsetsGeometry.only(
                  top: 59
              ),
              child: Center(
                child: Text(
                    'Dont Have an Account?',
                    textAlign: TextAlign.center,
                    style: AppTypography.MainPoppins
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.only(
                  top: 17,
                  bottom: 20),
              child: Center(
                child: InkWell(
                  onTap: (){context.router.push(CreateAccountRoute());},
                  child: Text(
                      'Create Account',
                      textAlign: TextAlign.center,
                      style: AppTypography.MainPoppins.copyWith(
                          color: AppColors.Accent,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}