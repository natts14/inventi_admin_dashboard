import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextStyle loginTitleStyle(Size size) => GoogleFonts.inter(
  fontSize: size.height * 0.060,
  fontWeight: FontWeight.bold,
);

TextStyle loginSubtitleStyle(Size size) =>
    GoogleFonts.inter(fontSize: size.height * 0.030);

TextStyle loginTermsAndPrivacyStyle(Size size) =>
    GoogleFonts.inter(fontSize: 15, color: Colors.grey, height: 1.5);

TextStyle haveAnAccountStyle(Size size) =>
    GoogleFonts.inter(fontSize: size.height * 0.022, color: Colors.black);

TextStyle loginOrSignUpTextStyle(Size size) => GoogleFonts.inter(
  fontSize: size.height * 0.022,
  fontWeight: FontWeight.w500,
  color: Colors.deepPurpleAccent,
);

TextStyle textFormFieldStyle() => const TextStyle(color: Colors.black);
