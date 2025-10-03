import 'package:flutter/material.dart';

void main() {
  runApp(Latihan2App());
}

class Latihan2App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Latihan2Page(),
    );
  }
}

class Latihan2Page extends StatefulWidget {
  @override
  _Latihan2PageState createState() => _Latihan2PageState();
}

class _Latihan2PageState extends State<Latihan2Page> {
  String _selectedOption = 'Pilihan 1';
  final List<String> _options = ['Pilihan 1', 'Pilihan 2', 'Pilihan 3'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('DropdownButton')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DropdownButton<String>(
              value: _selectedOption,
              items: _options.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedOption = newValue!;
                });
              },
            ),
            SizedBox(height: 20),
            Text(
              "Opsi yang dipilih: $_selectedOption",
              style: TextStyle(fontSize: 18),
            )
          ],
        ),
      ),
    );
  }
}
