import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base/config/styles/app_color.dart';
import 'package:flutter_base/config/styles/app_font_weight.dart';
import 'package:google_fonts/google_fonts.dart';

final appThemeData = {
  ThemeMode.light: ThemeData(
    brightness: Brightness.light,
    canvasColor: AppColor.onBackgroundColor,
    fontFamily: GoogleFonts.nunito().fontFamily,
    primaryColor: AppColor.primaryColor,
    primaryTextTheme: GoogleFonts.nunitoTextTheme(),
    cupertinoOverrideTheme: NoDefaultCupertinoThemeData(
      textTheme: CupertinoTextThemeData(
        textStyle: GoogleFonts.nunito(),
      ),
    ),
    scaffoldBackgroundColor: AppColor.pageBackgroundColor,
    shadowColor: AppColor.primaryColor.withOpacity(0.25),
    textTheme: GoogleFonts.nunitoTextTheme(),
    tabBarTheme: TabBarTheme(
      labelColor: AppColor.backgroundColor,
      labelStyle: GoogleFonts.nunito(
        textStyle: const TextStyle(
          fontWeight: AppFontWeight.regular,
          fontSize: 14,
        ),
      ),
      unselectedLabelColor: Colors.black26,
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: AppColor.primaryColor,
      ),
    ),
    highlightColor: Colors.transparent,
    splashColor: Colors.transparent,
    colorScheme: ThemeData()
        .colorScheme
        .copyWith(
          secondary: AppColor.secondaryColor,
          onPrimary: AppColor.onPrimaryColor,
          background: AppColor.backgroundColor,
          onSecondary: AppColor.onSecondaryColor,
          onTertiary: AppColor.primaryTxtColor,
          onSurface: AppColor.levelLockedColor,
        )
        .copyWith(background: AppColor.backgroundColor),
  ),
  ThemeMode.dark: ThemeData(
    primaryTextTheme: GoogleFonts.nunitoTextTheme(),
    textTheme: GoogleFonts.nunitoTextTheme(),
    fontFamily: GoogleFonts.nunito().fontFamily,
    shadowColor: AppColor.darkPrimaryColor.withOpacity(0.25),
    brightness: Brightness.dark,
    primaryColor: AppColor.darkPrimaryColor,
    scaffoldBackgroundColor: AppColor.darkPageBackgroundColor,
    canvasColor: AppColor.darkCanvasColor,
    tabBarTheme: TabBarTheme(
      labelColor: AppColor.darkCanvasColor,
      labelStyle: GoogleFonts.nunito(
        textStyle: const TextStyle(
          fontWeight: AppFontWeight.regular,
          fontSize: 14,
        ),
      ),
      unselectedLabelColor: Colors.black26,
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: AppColor.primaryColor,
      ),
    ),
    cupertinoOverrideTheme: NoDefaultCupertinoThemeData(
      textTheme: CupertinoTextThemeData(
        textStyle: GoogleFonts.nunito(),
      ),
    ),
    highlightColor: Colors.transparent,
    splashColor: Colors.transparent,
    colorScheme: ThemeData()
        .colorScheme
        .copyWith(
          brightness: Brightness.dark,
          secondary: AppColor.darkSecondaryColor,
          onPrimary: AppColor.darkOnPrimaryColor,
          background: AppColor.darkBackgroundColor,
          onSecondary: AppColor.darkOnSecondaryColor,
          onTertiary: AppColor.darkPrimaryTxtColor,
          onSurface: AppColor.darkLevelLockedColor,
        )
        .copyWith(background: AppColor.darkBackgroundColor),
  ),
};
