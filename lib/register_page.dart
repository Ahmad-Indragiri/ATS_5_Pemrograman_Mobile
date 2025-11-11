import 'package:flutter/material.dart';

// Halaman untuk registrasi akun baru
class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Controller untuk mengambil teks dari TextField
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  // Fungsi untuk menangani proses registrasi
  void _register() {
    // Cek jika field tidak kosong
    if (_usernameController.text.isNotEmpty &&
        _passwordController.text.isNotEmpty) {
      // Jika berhasil, tampilkan notifikasi SnackBar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Registrasi berhasil! Silakan login.')),
      );

      // Arahkan pengguna kembali ke halaman login
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      // Jika ada field kosong, tampilkan pesan error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Isi semua field terlebih dahulu!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register')), // Judul di AppBar
      body: Center(
        child: Container(
          width: 300, // Supaya tampilan tidak full screen
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.green.shade50, // Warna latar belakang form
            borderRadius: BorderRadius.circular(12), // Sudut membulat
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Supaya tinggi menyesuaikan isi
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
                obscureText: true, // Menyembunyikan teks password
              ),

              SizedBox(height: 20),

              // Tombol daftar
              ElevatedButton(
                onPressed: _register,
                child: Text('Daftar'),
              ),

              // Tombol teks untuk kembali ke login
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/login');
                },
                child: Text('Sudah punya akun? Login di sini'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
