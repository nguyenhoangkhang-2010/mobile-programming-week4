import 'package:app_week4/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:app_week4/maytinh.dart';
import 'maytinh.dart';

void main(){
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

