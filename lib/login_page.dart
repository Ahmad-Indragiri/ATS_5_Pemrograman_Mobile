import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

// StatefulWidget dipakai karena ada input dan perubahan state (misalnya saat login)
class _LoginPageState extends State<LoginPage> {

  // Controller untuk mengambil teks dari TextField
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  // Fungsi untuk proses login
  void _login() {
    // Jika kedua field tidak kosong, maka login dianggap berhasil
    if (_usernameController.text.isNotEmpty &&
        _passwordController.text.isNotEmpty) {
      // Ganti halaman ke '/home' tanpa bisa kembali ke login (pushReplacement)
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      // Jika ada field kosong, tampilkan pesan peringatan di bawah layar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Username atau password tidak boleh kosong!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar di atas layar dengan judul "Login"
      appBar: AppBar(title: Text('Login')),

      // Body ditengah layar
      body: Center(
        child: Container(
          width: 300, // Membatasi lebar agar tidak fullscreen
          padding: EdgeInsets.all(16), // Jarak di dalam container
          decoration: BoxDecoration(
            color: Colors.blue.shade50, // Warna latar belakang biru muda
            borderRadius: BorderRadius.circular(12), // Sudut melengkung
          ),

          // Kolom berisi form dan tombol
          child: Column(
            mainAxisSize: MainAxisSize.min, // Tinggi secukupnya isi
            children: [
              // Input username
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(labelText: 'Username'),
              ),

              // Input password
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true, // Menyembunyikan teks (••••)
              ),

              SizedBox(height: 20), // Jarak antar elemen

              // Tombol login
              ElevatedButton(
                onPressed: _login,
                child: Text('Login'),
              ),

              // Tombol teks ke halaman register
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/register');
                },
                child: Text('Belum punya akun? Daftar di sini'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
