import 'package:coffee_store/Core/Const/App_Color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyle {
  static TextStyle body({
    double fontSize = 18,
    FontWeight fontWeight = FontWeight.w600,
    Color color = AppColor.primaryBL,
  }) {
    return GoogleFonts.sora(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle title({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColor.primaryGR,
  }) {
    return GoogleFonts.sora(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }
}
