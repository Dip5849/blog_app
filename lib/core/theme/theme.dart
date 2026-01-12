import 'package:blog_app/core/theme/color_pallate.dart';
import 'package:flutter/material.dart';

class AppTheme {

  static OutlineInputBorder _border ([Color color = AppPallete.borderColor]) {
    return OutlineInputBorder(
        borderSide: BorderSide(color: color, width: 3),
        borderRadius: BorderRadius.circular(20)
      );
  }

  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor:  AppPallete.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.all(25),
      
      enabledBorder: _border(),
      focusedBorder: _border(AppPallete.gradient1),
      
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppPallete.backgroundColor,
    )
  );
}