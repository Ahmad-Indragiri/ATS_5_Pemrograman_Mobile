import 'package:flutter/material.dart';

// StatefulWidget digunakan karena nilai output akan berubah saat tombol ditekan
class CalculatorPage extends StatefulWidget {
  @override
  _CalculatorPageState createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  // Variabel utama untuk menyimpan hasil dan nilai sementara
  String output = "0"; // Tampilan hasil di layar
  double num1 = 0; // Angka pertama
  double num2 = 0; // Angka kedua
  String operand = ""; // Operator (+, -, x, /)

  // Fungsi utama saat tombol ditekan
  void buttonPressed(String buttonText) {
    // Tombol C → hapus semua nilai
    if (buttonText == "C") {
      output = "0";
      num1 = 0;
      num2 = 0;
      operand = "";
    }
    // Jika tombol operator ditekan
    else if (buttonText == "+" ||
        buttonText == "-" ||
        buttonText == "x" ||
        buttonText == "/") {
      num1 = double.parse(output); // simpan angka pertama
      operand = buttonText; // simpan operator
      output = "0"; // reset tampilan
    }
    // Jika tombol "=" ditekan → lakukan perhitungan
    else if (buttonText == "=") {
      num2 = double.parse(output); // ambil angka kedua

      // Pilih operasi berdasarkan operator
      if (operand == "+") {
        output = (num1 + num2).toString();
      }
      if (operand == "-") {
        output = (num1 - num2).toString();
      }
      if (operand == "x") {
        output = (num1 * num2).toString();
      }
      if (operand == "/") {
        output = (num1 / num2).toString();
      }

      // Reset semua nilai setelah hasil ditampilkan
      num1 = 0;
      num2 = 0;
      operand = "";
    }
    // Jika tombol angka ditekan
    else {
      // Jika sebelumnya masih "0", ganti dengan angka baru
      // Jika sudah ada angka, tambahkan di belakang
      output = output == "0" ? buttonText : output + buttonText;
    }

    // Panggil setState agar tampilan diperbarui
    setState(() {});
  }

  // Fungsi untuk membuat tombol kalkulator (agar tidak berulang)
  Widget buildButton(String text) {
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(20),
          backgroundColor: Colors.blue.shade100, // Warna tombol
        ),
        onPressed: () => buttonPressed(text),
        child: Text(
          text,
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kalkulator")),
      body: Center(
        child: Container(
          width: 300, // agar tidak tampil full screen
          decoration: BoxDecoration(
            color: Colors.grey.shade100, // warna latar kalkulator
            borderRadius: BorderRadius.circular(12), // sudut membulat
          ),
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min, // tinggi menyesuaikan isi
            children: [
              // Bagian layar hasil
              Text(
                output,
                style: TextStyle(fontSize: 40),
              ),
              SizedBox(height: 20),

              // Baris tombol angka & operator
              Row(
                  children: [buildButton("7"), buildButton("8"), buildButton("9"), buildButton("/")]),
              Row(
                  children: [buildButton("4"), buildButton("5"), buildButton("6"), buildButton("x")]),
              Row(
                  children: [buildButton("1"), buildButton("2"), buildButton("3"), buildButton("-")]),
              Row(
                  children: [buildButton("C"), buildButton("0"), buildButton("="), buildButton("+")]),
            ],
          ),
        ),
      ),
    );
  }
}
