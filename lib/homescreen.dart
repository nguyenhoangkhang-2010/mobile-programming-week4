import 'package:app_week4/huitapp.dart';
import 'package:app_week4/medical.dart';
import 'package:app_week4/music.dart';
import 'package:app_week4/payscreen.dart';
import 'package:app_week4/reactionapp.dart';
import 'package:flutter/material.dart';
import 'maytinh.dart';

class HomePage extends StatelessWidget {
  Widget buildButton(BuildContext context, String title, Widget screen)
  {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(20),
        ),
      onPressed: ()
      {
        Navigator.push(
          context, 
          MaterialPageRoute(
            builder: (context) => screen,
        ),
      );
    },
    child: Text(
      title,
      style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CalculatorScreen"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
            buildButton(context, "Bài 1", CalculatorScreen()),
            buildButton(context, "Bài 2", HUIT()),
            buildButton(context, "Bài 3", Reaction()),
            buildButton(context, "Bài 4", WalletUI()),
            buildButton(context, "Bài 5", MedicalUI()),
            buildButton(context, "Bài 6", MusicUI())
          ]
        ),
      ),
    );
  }
}

