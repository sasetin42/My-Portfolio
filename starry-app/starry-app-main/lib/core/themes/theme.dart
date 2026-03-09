import 'package:flutter/material.dart';
import 'package:starry_app/core/themes/colors.dart';

abstract class AppTheme {
  static const _textTheme = TextTheme(
    /// Big attention-grabbing text
    ///Chips, small labels
    ///Hero Text
    displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w600),

    ///Large headings
    displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),

    ///Smaller hero text
    displaySmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),

    /// Section / page headings //Page title
    headlineLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),

    ///Section heading
    headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),

    ///Subsection heading
    headlineSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),

    /// Titles for cards, dialogs, list items / AppBar / Dialog title
    titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),

    ///Card title, list item title
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),

    ///Subtitle text
    titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),

 
    /// Body text ///Main body text
    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),

    ///Secondary body
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),

    ///Helper text
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),

    
    /// Labels (buttons, chips, captions) button text
    labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),

    ///Chips, small labels
    labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),

    ///Tiny captions
    labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
  );



  static  ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    fontFamily: 'Poppins',
    textTheme: _textTheme,
    appBarTheme: AppBarTheme(backgroundColor: AppColors.lightColorScheme.surface),
    scaffoldBackgroundColor: AppColors.lightColorScheme.surface,
    colorScheme: AppColors.lightColorScheme,
  );
}
