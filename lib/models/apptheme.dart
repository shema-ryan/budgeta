import 'package:flutter/material.dart';

final lightTheme = ThemeData(

  elevatedButtonTheme: ElevatedButtonThemeData(
    style:ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(10) , 
      ),
      backgroundColor: Color(0xff2E9CA6) , 
      foregroundColor: Colors.white, 
    )
  ),
  brightness: Brightness.light,
  primaryColor: Color(0xff2E9CA6),
  fontFamily: 'Poppins',
  colorScheme: ColorScheme.fromSeed(seedColor: Color(0xff2E9CA6) ),
);
final darkTheme = ThemeData(brightness: Brightness.dark , fontFamily: 'Poppins',
colorScheme: ColorScheme.fromSeed(seedColor:  Color(0xff2E9CA6) )
);
