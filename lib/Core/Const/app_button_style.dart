import 'package:coffee_store/Core/Const/App_Color.dart';
import 'package:coffee_store/Core/Const/app_text_style.dart';
import 'package:flutter/material.dart';

class AppButtonStyle extends StatelessWidget {
  const AppButtonStyle({
    super.key,
    required this.textbut,
    this.width,
    required this.onPressed,
  });
  final String textbut;
  final double? width;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.colorBR,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(textbut, style: AppTextStyle.body(color: AppColor.colorWH)),
      ),
    );
  }
}
