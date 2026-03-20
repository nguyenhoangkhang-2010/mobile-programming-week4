import 'package:flutter/material.dart';
import 'dart:math';

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {

  double firstNumber = 0;
  String operator = "";
  bool isNewInput = false;
  String display = "0";
  int selectedIndex = 0;

void backspace() {
  setState(() {

    if (display.length > 1) {
      display = display.substring(0, display.length - 1);
    } else {
      display = "0";
    }

  });
}

void buttonPressed(String value) {
  setState(() {
    if (value == "C") {
      display = "0";
      firstNumber = 0;
      operator = "";
      return;
    }

    if (RegExp(r'^[0-9.]$').hasMatch(value)) {
      if (isNewInput) {
        display = value;
        isNewInput = false;
      } else {
        display = display == "0" ? value : display + value;
      }
      return;
    }

    if (["+", "-", "×", "÷"].contains(value)) {
      firstNumber = double.parse(display);
      operator = value;
      isNewInput = true;
      return;
    }

    if (value == "x²") {
      double num = double.parse(display);
      display = (num * num).toString();
      return;
    }

    if (value == "1/x") {
      double num = double.parse(display);
      display = (1 / num).toString();
      return;
    }

    if (value == "√x") {
      double num = double.parse(display);
      display = (num >= 0)
        ? sqrt(num).toString()
        : "Error";
      return;
    }

    if (value == "+/-") {
      if (display.startsWith("-")) {
        display = display.substring(1);
      } else {
        display = "-$display";
      }
      return;
    }

    if (value == "=") {
      double secondNumber = double.parse(display);
      double result = 0;

      switch (operator) {
        case "+":
          result = firstNumber + secondNumber;
          break;
        case "-":
          result = firstNumber - secondNumber;
          break;
        case "×":
          result = firstNumber * secondNumber;
          break;
        case "÷":
          result = secondNumber != 0
              ? firstNumber / secondNumber
              : 0;
          break;
      }

      display = result.toString();
      operator = "";
      isNewInput = true;
      return;
    }

  });
}

  Widget buildButton(String text) {
  return Expanded(
    child: AspectRatio(
      aspectRatio: 1,
      child: Container(
        margin: EdgeInsets.all(4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () => buttonPressed(text),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 24,
              color: Colors.black,
              ),
          ),
        ),
      ),
    ),
  );
}

Widget buildIconButton(IconData icon) {
  return Expanded(
    child: AspectRatio(
      aspectRatio: 1,
      child: Container(
        margin: const EdgeInsets.all(4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: backspace,
          child: Icon(
            icon,
            size: 28,
            color: Colors.black,
          ),
        ),
      ),
    ),
  );
}

Widget buildMenuItem(int index, IconData icon, String title) {
  bool isSelected = selectedIndex == index;

  return Container(
    color: isSelected ? Colors.grey[300] : Colors.transparent,
    child: Row(
      children: [

        // thanh xanh
        if (isSelected)
          Container(
            margin: const EdgeInsets.only(left: 6),
            width: 4,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(4),
            ),
          )
        else
          const SizedBox(width: 10),

        Expanded(
          child: ListTile(
            leading: Icon(icon, color: Colors.black),
            title: Text(
              title,
              style: const TextStyle(color: Colors.black),
            ),
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
          ),
        ),
      ],
    ),
  );
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Standard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              Navigator.pop(context);
            },
          )
        ],
      ),

  drawer: Drawer(
  child: ListView(
    padding: EdgeInsets.zero,
    children: [

      SizedBox(
        height: 80,
        child: DrawerHeader(
          margin: EdgeInsets.zero,
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Calculator",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),

      buildMenuItem(0, Icons.calculate, "Standard"),
      buildMenuItem(1, Icons.science, "Scientific"),
      buildMenuItem(2, Icons.show_chart, "Graphing"),
      buildMenuItem(3, Icons.code, "Programmer"),
      buildMenuItem(4, Icons.date_range, "Date calculation"),

      const Padding(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
        child: Text(
          "Converter",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),

      buildMenuItem(5, Icons.currency_exchange, "Currency"),
      buildMenuItem(6, Icons.volume_up, "Volume"),
      buildMenuItem(7, Icons.straighten, "Length"),
      buildMenuItem(8, Icons.scale, "Weight and mass"),
      buildMenuItem(9, Icons.thermostat, "Temperature"),
      buildMenuItem(10, Icons.local_fire_department, "Energy"),
      buildMenuItem(11, Icons.crop_square, "Area"),
      buildMenuItem(12, Icons.speed, "Speed"),

      const Divider(),

      buildMenuItem(13, Icons.settings, "Settings")
    ],
  ),
),

      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.all(20),
            child: Text(
              display,
              style: TextStyle(
                fontSize: 60,
                color: Colors.black
              ),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Text("MC"),
              Text("MR"),
              Text("M+"),
              Text("M-"),
              Text("MS"),
            ],
          ),

          SizedBox(height: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                Row(children: [
                  buildButton("%"),
                  buildButton("CE"),
                  buildButton("C"),
                  buildIconButton(Icons.backspace),
                ]),

                Row(children: [
                  buildButton("1/x"),
                  buildButton("x²"),
                  buildButton("√x"),
                  buildButton("÷"),
                ]),

                Row(children: [
                  buildButton("7"),
                  buildButton("8"),
                  buildButton("9"),
                  buildButton("×"),
                ]),

                Row(children: [
                  buildButton("4"),
                  buildButton("5"),
                  buildButton("6"),
                  buildButton("-"),
                ]),

                Row(children: [
                  buildButton("1"),
                  buildButton("2"),
                  buildButton("3"),
                  buildButton("+"),
                ]),

                Row(children: [
                  buildButton("+/-"),
                  buildButton("0"),
                  buildButton("."),
                  buildButton("="),
                ]),
              ],
            ),
          )
        ],
      ),
    );
  }
}