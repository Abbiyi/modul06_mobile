import 'package:flutter/material.dart';

void main() {
  runApp(Latihan1App());
}

class Latihan1App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Latihan1Page(),
    );
  }
}

class Latihan1Page extends StatefulWidget {
  @override
  _Latihan1PageState createState() => _Latihan1PageState();
}

class _Latihan1PageState extends State<Latihan1Page> {
  String _inputText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('TextField')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Masukkan teks',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _inputText = value;
                });
              },
            ),
            SizedBox(height: 20),
            Text(
              "Hasil input: $_inputText",
              style: TextStyle(fontSize: 18),
            )
          ],
        ),
      ),
    );
  }
}
