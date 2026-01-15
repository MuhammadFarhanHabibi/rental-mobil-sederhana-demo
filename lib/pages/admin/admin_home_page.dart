import 'package:flutter/material.dart';
import 'car_crud_page.dart';
import 'order_list_page.dart';
import '../login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'laporan_bulanan_page.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  Future<void> _logout(BuildContext ctx) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (ctx.mounted) {
      Navigator.pushAndRemoveUntil(
        ctx,
        MaterialPageRoute(builder: (_) => const LoginPage()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE), // Abu-abu sangat muda agar kartu putih terlihat pop-out
      appBar: AppBar(
        title: const Text(
          'Admin Rohman Trans',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo[900],
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section yang Simetris
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(bottom: 40, top: 10),
              decoration: BoxDecoration(
                color: Colors.indigo[900],
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                    child: const CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.person, size: 40, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Administrator",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Bagian Menu dengan Jarak Presisi
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildAdminMenu(
                    context,
                    title: "Kelola Mobil",
                    desc: "Tambah, edit, atau hapus armada",
                    icon: Icons.directions_car,
                    color: Colors.blue[800]!,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CarCrudPage())),
                  ),
                  const SizedBox(height: 16),
                  _buildAdminMenu(
                    context,
                    title: "Daftar Pesanan",
                    desc: "Lihat semua transaksi penyewaan",
                    icon: Icons.assignment,
                    color: Colors.orange[800]!,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderListPage())),
                  ),
                  const SizedBox(height: 16),
                  _buildAdminMenu(
                    context,
                    title: "Laporan Bulanan",
                    desc: "Rekap data pendapatan bulanan",
                    icon: Icons.bar_chart_rounded,
                    color: Colors.teal[700]!,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LaporanBulananPage())),
                  ),
                  const SizedBox(height: 16),
                  _buildAdminMenu(
                    context,
                    title: "Keluar Aplikasi",
                    desc: "Logout dari akun admin",
                    icon: Icons.logout_rounded,
                    color: Colors.red[700]!,
                    onTap: () => _logout(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Widget Helper yang diperbaiki untuk Simetri Total
  Widget _buildAdminMenu(
    BuildContext context, {
    required String title,
    required String desc,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Ikon di kiri dengan box yang simetris
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: color, size: 26),
                ),
                const SizedBox(width: 16),
                // Teks di tengah (Expanded agar mengisi ruang sisa secara rata)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        desc,
                        style: const TextStyle(
                          color: Colors.black45,
                          fontSize: 12,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // Panah di kanan
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: Colors.black.withOpacity(0.2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}