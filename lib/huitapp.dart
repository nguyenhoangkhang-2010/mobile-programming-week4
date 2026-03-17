import 'dart:async';

import 'package:app_week4/homescreen.dart';
import 'package:flutter/material.dart';

class HUIT extends StatefulWidget {
  const HUIT({super.key});

  @override
  State<HUIT> createState() => _HUITState();
}

class _HUITState extends State<HUIT> {
  @override
  int currentIndex = 0;

  final List<Widget> pages = [
    HomeHUIT(),
    Library(),
    LabPage(),
    Sport(),
  ];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cơ sở vật chất HUIT"),
      ),
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,

        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,

        onTap: (index){
          setState(() {
            currentIndex = index;
          });
        },
        items: const[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
          label: "Trang chủ",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.local_library),
          label: "Thư viện",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.science),
          label: "Phòng lab",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.sports_soccer),
          label: "Thể thao",
          ),
        ],
      ),
    );
  }
}

class HomeHUIT extends StatelessWidget {
  const HomeHUIT({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Giới thiệu trường đại học Công Thương TP.HCM",
        style: TextStyle(fontSize: 22),
      ),
    );
  }
}

class Library extends StatelessWidget {
  const Library({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Thư viện đại học Công Thương TP.HCM",
        style: TextStyle(fontSize: 20),
      ),
    );
  } 
}

class LabPage extends StatelessWidget {
  const LabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Phòng LAB",
        style: TextStyle(fontSize: 20),
      ),
    );
  }
}

class Sport extends StatelessWidget {
  const Sport({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Khu thể thao",
        style: TextStyle(fontSize: 20),
      ),
    );
  }
}