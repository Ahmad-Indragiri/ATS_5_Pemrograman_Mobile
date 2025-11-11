import 'package:flutter/material.dart';

// Halaman penghitung sederhana (Counting Page)
class CountingPage extends StatefulWidget {
  @override
  _CountingPageState createState() => _CountingPageState();
}

class _CountingPageState extends State<CountingPage> {
  int _counter = 0; // variabel untuk menyimpan angka saat ini

  // Fungsi untuk menambah angka
  void _increment() {
    setState(() {
      _counter++;
    });
  }

  // Fungsi untuk mengurangi angka
  void _decrement() {
    setState(() {
      _counter--;
    });
  }

  // Fungsi untuk mengatur ulang angka ke 0
  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Counting Page"), // Judul di AppBar
      ),
      body: Center(
        child: Container(
          width: 300, // Agar tidak layar penuh
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.pink.shade50, // Warna latar dalam container
            borderRadius: BorderRadius.circular(16), // Sudut melengkung
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "HITUNG ANGKA",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Text(
                '$_counter', // Menampilkan nilai counter
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),

              // Deretan tombol kontrol
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: _decrement,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                    ),
                    child: Icon(Icons.remove),
                  ),
                  ElevatedButton(
                    onPressed: _reset,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    child: Icon(Icons.refresh),
                  ),
                  ElevatedButton(
                    onPressed: _increment,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
