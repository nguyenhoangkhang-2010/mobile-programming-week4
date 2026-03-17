import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {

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

    if (display == "0") {
      display = value;
    } else {
      display = display + value;
    }

    if (value == "C") {
      display = "0";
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