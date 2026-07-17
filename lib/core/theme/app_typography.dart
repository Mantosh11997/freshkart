import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  AppTypography._();

  static TextTheme get textTheme => GoogleFonts.poppinsTextTheme();

  static TextStyle get headline =>
      GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600);

  static TextStyle get title =>
      GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600);

  static TextStyle get body =>
      GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w400);

  static TextStyle get caption =>
      GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400);
}
