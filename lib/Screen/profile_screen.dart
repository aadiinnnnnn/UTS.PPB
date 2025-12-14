import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            // Bagian Header Profil
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                  'https://via.placeholder.com/150/B2DFDB/FFFFFF?Text=User'),
            ),
            const SizedBox(height: 12),
            const Text(
              'Apotek Pengguna',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'pengguna@email.com',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),

            // Menu Profil
            _buildProfileMenu(
              context,
              icon: Icons.person_outline,
              text: 'Edit Profil',
              onTap: () {},
            ),
            _buildProfileMenu(
              context,
              icon: Icons.location_on_outlined,
              text: 'Alamat Pengiriman',
              onTap: () {},
            ),
            _buildProfileMenu(
              context,
              icon: Icons.settings_outlined,
              text: 'Pengaturan',
              onTap: () {},
            ),
            _buildProfileMenu(
              context,
              icon: Icons.help_outline,
              text: 'Pusat Bantuan',
              onTap: () {},
            ),
            const Divider(indent: 20, endIndent: 20),
            _buildProfileMenu(
              context,
              icon: Icons.logout,
              text: 'Keluar',
              textColor: Colors.red,
              onTap: () {
                // Fungsi untuk logout
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileMenu(BuildContext context,
      {required IconData icon,
      required String text,
      required VoidCallback onTap,
      Color? textColor}) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).primaryColor),
      title: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
