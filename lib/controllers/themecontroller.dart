import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

//local import 
import '../models/models.dart';

class ThemeController extends StateNotifier<ThemeData>{
  ThemeController(): super(lightTheme);
  void changeTheme(bool toggleTheme){
    state = toggleTheme ? lightTheme : darkTheme ;
  }
}

// handler theme notifier.
final themeController = StateNotifierProvider<ThemeController , ThemeData>((ref)=> ThemeController());