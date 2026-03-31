import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:petzon/utils/theme/app_colors.dart';
import 'package:petzon/utils/theme/app_font_sizes.dart';

class AppFontStyle {
  static TextStyle xsmalltextstyle(BuildContext context , Color color) => GoogleFonts.inter(
    fontSize: AppFontSizes.xs(context),
    fontWeight: FontWeight.w500,
    color: color ,
  );

  static TextStyle twelvesmalltextstyle(BuildContext context, Color color) =>
      GoogleFonts.inter(
        fontSize: AppFontSizes.twelve(context),
        fontWeight: FontWeight.w500,
        color: color,
      );
  
  static TextStyle smalltextstyle(BuildContext context, Color color) =>
      GoogleFonts.inter(
        fontSize: AppFontSizes.s(context),
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle mediumtextstyle(
    BuildContext context,
    Color color,
    // FontWeight? fontWeight,
  ) => GoogleFonts.inter(
    fontSize: AppFontSizes.m(context),
    fontWeight: FontWeight.w500,
    color: color,
  );

  static TextStyle largetextstyle(BuildContext context, Color color) =>
      GoogleFonts.inter(
        fontSize: AppFontSizes.l(context),
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle xlargetextstyle(BuildContext context, Color color) =>
      GoogleFonts.inter(
        fontSize: AppFontSizes.xl(context),
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle xxlargetextstyle(BuildContext context, Color color) =>
      GoogleFonts.inter(
        fontSize: AppFontSizes.xxl(context),
        fontWeight: FontWeight.w500,
        color: color,
      );
}
