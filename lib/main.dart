import 'package:flutter/material.dart';
import 'latihan1.dart';
import 'latihan2.dart';
import 'latihan3.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Latihan Modul 6',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [Latihan1Page(), Latihan2Page(), Latihan3Page()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Modul 6')),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: 'Latihan 1',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Latihan 2'),
          BottomNavigationBarItem(
            icon: Icon(Icons.widgets),
            label: 'Latihan 3',
          ),
        ],
      ),
    );
  }
}
