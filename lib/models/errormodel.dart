import 'package:auto_size_text/auto_size_text.dart';
import 'package:budgeta/main.dart';
import 'package:flutter/material.dart';

// my exception.
class MyException implements Exception{
  final String message ; 
  MyException(this.message);
 @override
  String toString()=> message ; 
}

// custom error message 
void showError(Exception exception) =>
    scaffoldMessengerKey.currentState!.showSnackBar(
      SnackBar(
        margin: const EdgeInsets.all(10),
        backgroundColor: Colors.redAccent,
        padding: const EdgeInsets.all(10),
        elevation: 10,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        content: Center(
          child: AutoSizeText(
            exception.toString(),
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
