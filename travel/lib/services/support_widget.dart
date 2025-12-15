import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppWidget{
  static TextStyle headlineTextStyle(double size, bool isBold){
    return TextStyle(color: Colors.black, fontSize: size, fontFamily: 'Poppins', fontWeight: isBold? FontWeight.w600 : FontWeight.normal);
  }
}