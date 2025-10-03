import 'package:flutter/material.dart';

void main() {
  runApp(Latihan3App());
}

class Latihan3App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Latihan3Page(),
    );
  }
}

class Latihan3Page extends StatefulWidget {
  @override
  _Latihan3PageState createState() => _Latihan3PageState();
}

class _Latihan3PageState extends State<Latihan3Page> {
  String _name = '';
  double _sliderValue = 0;
  bool _switchValue = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Gabungan')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Masukkan Nama',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _name = value;
                });
              },
            ),
            SizedBox(height: 20),
            Text("Nilai Slider: ${_sliderValue.toStringAsFixed(1)}"),
            Slider(
              value: _sliderValue,
              min: 0,
              max: 100,
              onChanged: (value) {
                setState(() {
                  _sliderValue = value;
                });
              },
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text("Aktifkan Switch: "),
                Switch(
                  value: _switchValue,
                  onChanged: (value) {
                    setState(() {
                      _switchValue = value;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                String status = _switchValue ? "Aktif" : "Nonaktif";
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        "Nama: $_name, Slider: ${_sliderValue.toStringAsFixed(1)}, Switch: $status"),
                  ),
                );
              },
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
