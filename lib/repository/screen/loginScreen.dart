import 'package:blink_it/domain/constant/appcolors.dart';
import 'package:blink_it/repository/Uihelper/Widgets.dart';
import 'package:blink_it/repository/screen/bottomnavigationbar/bottomnavigationbar.dart';
import 'package:flutter/material.dart';

import 'home/homeScreen.dart';

class loginScreen extends StatelessWidget {
  const loginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BackGroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Header image
            Uihelper.CustomImg(img: 'onboarding.png'),

            /// blink it logo
            Uihelper.CustomImg(img: 'blinkit logo.png'),

            /// Information Text
            Uihelper.CustomText(
              text: 'India’s last minute app',
              textColor: Color(0xFF000000),
              textSize: 20,
              fontWeight: FontWeight.w700,
              fontFamily: 'bold',
            ),
            SizedBox(height: 10),

            /// Container (user information + login button)
            Card(
              elevation: 4,
              shadowColor: Colors.black,
              child: Container(
                height: 200,
                width: 350,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  color: Color(0xFFFFFFFF),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 15),
                    Uihelper.CustomText(
                      text: 'jaime lannister',
                      textColor: Color(0xFF000000),
                      textSize: 15,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'regular',
                    ),
                    SizedBox(height: 2),
                    Uihelper.CustomText(
                      text: '78277XXXX',
                      textColor: Color(0xFF9C9C9C),
                      textSize: 12,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'bold',
                    ),
                    SizedBox(height: 5),
                    SizedBox(
                      height: 48,
                      width: 295,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => bottomNavigationBar(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFE23744),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.all(
                              Radius.circular(10),
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Uihelper.CustomText(
                              text: 'Login  with',
                              textColor: Color(0xFFFFFFFF),
                              textSize: 14,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'bold',
                            ),
                            SizedBox(width: 8),
                            Uihelper.CustomImg(img: 'zomato.png'),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Uihelper.CustomText(
                      text:
                          'Access your saved addresses from Zomato automatically!',
                      textColor: Color(0xFF9C9C9C),
                      textSize: 9,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'regular',
                    ),
                    SizedBox(height: 35),
                    Uihelper.CustomText(
                      text: 'or login with phone number',
                      textColor: Color(0xFF269237),
                      textSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'regular',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
