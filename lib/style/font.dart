import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:goscent_application/style/color.dart';

class AppTextStyles {
  static final TextStyle Title1 = GoogleFonts.robotoCondensed(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColorStyles.colorScheme.primary,
  );

  static final TextStyle Title2 = GoogleFonts.robotoCondensed(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColorStyles.colorScheme.secondary,
  );

  static final TextStyle Text1 = GoogleFonts.robotoCondensed(
    fontSize: 16,
    fontWeight: FontWeight.w300,
    color: AppColorStyles.colorScheme.primary,
  );

  static final TextStyle Text2 = GoogleFonts.robotoCondensed(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColorStyles.colorScheme.primary,
  );

  static final TextStyle TextButton1 = GoogleFonts.robotoCondensed(
    fontSize: 30,
    fontWeight: FontWeight.w500,
    color: AppColorStyles.colorScheme.primary,
  );

  static final TextStyle TextButton2 = GoogleFonts.robotoCondensed(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );
}