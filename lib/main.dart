import 'package:flutter/material.dart';
import 'package:pertemuan6/Widget/Grid.dart';
import 'package:pertemuan6/Widget/List.dart';

void main() {
  runApp(MaterialApp(
    title: "Wisata Indonesia",
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      fontFamily: 'Poppins',
      primaryColor: Colors.teal,
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ),
    home: const HalamanUtama(),
  ));
}

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF00B4DB), Color(0xFF0083B0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: const Text("Wisata Indonesia"),
            bottom: const TabBar(
              indicatorColor: Colors.white,
              tabs: [
                Tab(icon: Icon(Icons.list, color: Colors.white), text: "List"),
                Tab(icon: Icon(Icons.grid_on, color: Colors.white), text: "Grid"),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              TampilkanList(),
              TampilkanGrid(),
            ],
          ),
        ),
      ),
    );
  }
}
