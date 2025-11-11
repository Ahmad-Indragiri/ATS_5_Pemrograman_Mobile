import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  // Fungsi navigasi ke halaman tertentu
  void navigateTo(BuildContext context, String route) {
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard Menu'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              // Kembali ke halaman login
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: Center(
        child: Container(
          width: 340, // agar tampilan tidak full screen
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Selamat Datang di Dashboard!',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey[800],
                ),
              ),
              SizedBox(height: 20),

              // Menu dalam bentuk grid 2 kolom
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _buildMenuBox(
                    context,
                    icon: Icons.calculate,
                    color: Colors.blueAccent,
                    text: 'Kalkulator',
                    onTap: () => navigateTo(context, '/calculator'),
                  ),
                  _buildMenuBox(
                    context,
                    icon: Icons.person,
                    color: Colors.green,
                    text: 'Profil',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Menu Profil belum tersedia')),
                      );
                    },
                  ),
                  _buildMenuBox(
                    context,
                    icon: Icons.settings,
                    color: Colors.orange,
                    text: 'Pengaturan',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Menu Pengaturan belum tersedia')),
                      );
                    },
                  ),
                  _buildMenuBox(
                    context,
                    icon: Icons.calculate_rounded,
                    color: Colors.cyan,
                    text: 'Counting',
                    onTap: () => navigateTo(context, '/counting'),
                  ),
                  _buildMenuBox(
                    context,
                    icon: Icons.logout,
                    color: Colors.redAccent,
                    text: 'Logout',
                    onTap: () {
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget kotak menu (reusable)
  Widget _buildMenuBox(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 40),
            SizedBox(height: 10),
            Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.blueGrey[900],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
