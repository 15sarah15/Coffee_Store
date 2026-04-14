import 'package:coffee_store/Core/Const/app_button_style.dart';
import 'package:coffee_store/Feature/HomePages/Views/HomeScreen.dart';
import 'package:flutter/material.dart';
import 'package:coffee_store/Core/Const/App_Color.dart';
import 'package:coffee_store/Core/Const/app_text_style.dart';
import 'package:gap/gap.dart';

class Splashscreen extends StatelessWidget {
  const Splashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryBL,
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            child: Image.asset("images/splashcoffee.png", fit: BoxFit.cover),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "Fall in Love with \nCoffee in Blissful \nDelight!",
                    style: AppTextStyle.body(
                      color: AppColor.colorWH,
                      fontSize: 35,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Gap(15),
                  Text(
                    "Welcome to our cozy coffee corner, where\nevery cup is a delightful for you.",
                    textAlign: TextAlign.center,
                    style: AppTextStyle.title(),
                  ),
                  Gap(30),
                  AppButtonStyle(
                    textbut: "Get Started",
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                      );
                    },
                  ),
                  Gap(40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
