import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isNotificationOn = true;
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Pengaturan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo[900],
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- SECTION: AKUN ---
            _buildSectionTitle("Akun"),
            _buildSettingItem(
              icon: Icons.person_outline,
              title: "Edit Profil",
              subtitle: "Ubah nama, email, dan nomor telepon",
              onTap: () {},
            ),
            _buildSettingItem(
              icon: Icons.lock_outline,
              title: "Ubah Kata Sandi",
              subtitle: "Perbarui keamanan akun Anda",
              onTap: () {},
            ),

            const Divider(height: 40, thickness: 1, indent: 20, endIndent: 20),

            // --- SECTION: PREFERENSI ---
            _buildSectionTitle("Preferensi"),
            _buildSwitchItem(
              icon: Icons.notifications_active_outlined,
              title: "Notifikasi",
              value: _isNotificationOn,
              onChanged: (val) => setState(() => _isNotificationOn = val),
            ),
            _buildSwitchItem(
              icon: Icons.dark_mode_outlined,
              title: "Mode Gelap",
              value: _isDarkMode,
              onChanged: (val) => setState(() => _isDarkMode = val),
            ),

            const Divider(height: 40, thickness: 1, indent: 20, endIndent: 20),

            // --- SECTION: DUKUNGAN ---
            _buildSectionTitle("Dukungan"),
            _buildSettingItem(
              icon: Icons.help_outline,
              title: "Pusat Bantuan",
              subtitle: "FAQ dan bantuan pelanggan",
              onTap: () {},
            ),
            _buildSettingItem(
              icon: Icons.info_outline,
              title: "Tentang Aplikasi",
              subtitle: "Versi 1.0.0 (Rohman Trans)",
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk Judul Seksi (Teks Hitam Tebal)
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.indigo[900],
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  // Widget untuk Item List Biasa (Teks Hitam Kontras)
  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.grey[100], shape: BoxShape.circle),
        child: Icon(icon, color: Colors.black, size: 22),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: Colors.black54, fontSize: 12),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.black26),
    );
  }

  // Widget untuk Item List dengan Switch
  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.grey[100], shape: BoxShape.circle),
        child: Icon(icon, color: Colors.black, size: 22),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.indigo[900],
      ),
    );
  }
}