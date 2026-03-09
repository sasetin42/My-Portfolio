import 'package:flutter/material.dart';

abstract final class AppColors {
  static const dirtyBlue  = Color(0xFF3574B0);
  static const blueBtn  = Color(0xFF5F93C4); // Color Button
  static const white  = Color(0xFFFFFFFF); // text color on primary
  static const bluedark  = Color(0xFF051339); // Dark blue Color Button
  static const black  =  Color(0xFF111111); // 
  static const navyBlue  =  Color(0xFF000033); // 
  // static const black1  = Color(0xFF3F3F3F); // 
  static const grey  = Color(0xFF646464); 
  static const accentGrey  = Color(0xFFF5F5F5); 
  static const lightBlueContainer  = Color(0xFFC7DBEF); 
  static const red = Color(0xFFE74C3C);
  static const violet = Color(0xFF272648);

  static const disableblueBtn  = Color(0xFFAFCAE4); // Color Button
  static const greyFilledColor = Color(0xFFF5F5F5);

  static const lightColorScheme = ColorScheme(
    brightness: Brightness.light,

    primary: bluedark, 
    onPrimary: white, 

    secondary: blueBtn, 
    onSecondary: white, // text/icon on secondary

    // Surfaces & backgrounds
    surface: white, 
    onSurface: black,
    
    primaryContainer: blueBtn,
    onPrimaryContainer: white,

    secondaryContainer: lightBlueContainer,
    onSecondaryContainer: black,

    onSurfaceVariant: grey, // text/icons on those

    // Errors
    error: red, // error bg
    onError: white, // readable fg on error

    
    // Utility roles
    outline: grey, // borders/dividers
    shadow: Color.fromARGB(143, 17, 17, 17), // shadows (FAB, dialogs)

    inversePrimary: blueBtn, // contrasting version of primary
    inverseSurface: bluedark, // overlay surfaces in dark layers
    onInverseSurface: white, // text/icons on inverseSurface
  );
}
