import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../db/database_helper.dart';
import '../../models/car_model.dart';
import '../login_page.dart';
import 'car_detail_page.dart';
import 'user_orders_page.dart';
import 'settings_page.dart';
import 'help_center_page.dart';

class UserHomePage extends StatefulWidget {
  const UserHomePage({super.key});

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  List<Car> cars = [];
  bool _loading = true;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _loadCars();
  }

  Future<void> _loadCars() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 500));
    cars = await DatabaseHelper.getCars();
    setState(() => _loading = false);
  }

  Future<void> _logout(BuildContext ctx) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (ctx.mounted) {
      Navigator.pushReplacement(ctx, MaterialPageRoute(builder: (_) => const LoginPage()));
    }
  }

  // --- HALAMAN 1: JELAJAH (HOME) ---
  Widget _buildHome() {
    return CustomScrollView(
      slivers: [
        // Header Baru yang Lebih Teratur & Sistematis
        SliverToBoxAdapter(
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 30),
            decoration: BoxDecoration(
              color: Colors.indigo[900],
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(35),
                bottomRight: Radius.circular(35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Baris Identitas & Notifikasi
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Halo, Pengguna!", 
                          style: TextStyle(color: Colors.indigo[100], fontSize: 14)),
                        const Text("Selamat Datang", 
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.notifications_none, color: Colors.white),
                        onPressed: () {},
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 25),
                // Judul Utama
                const Text("Cari Mobil\nImpian Anda", 
                  style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, height: 1.2)),
                const SizedBox(height: 25),
                // Search Bar (Visual Saja)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Cari merek atau model...",
                      border: InputBorder.none,
                      icon: Icon(Icons.search, color: Colors.indigo[900]),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Section Title
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(24, 30, 24, 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Armada Tersedia", 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                Text("Lihat Semua", style: TextStyle(color: Colors.indigo, fontSize: 13, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),

        // Grid Armada Mobil
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: _loading
              ? const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator(color: Colors.indigo)),
                )
              : cars.isEmpty
                  ? const SliverFillRemaining(
                      child: Center(child: Text("Tidak ada mobil tersedia", 
                        style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold))),
                    )
                  : SliverGrid(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.75,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, i) => _buildCarCard(cars[i]),
                        childCount: cars.length,
                      ),
                    ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 100)), // Padding bawah agar tidak tertutup Navbar
      ],
    );
  }

  Widget _buildCarCard(Car car) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CarDetailPage(car: car))),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: Container(
                  width: double.infinity,
                  color: Colors.grey[100],
                  child: car.imagePath == null
                      ? Icon(Icons.directions_car, size: 40, color: Colors.indigo[100])
                      : Image.file(File(car.imagePath!), fit: BoxFit.cover),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(car.brand ?? "Kategori", 
                          style: TextStyle(color: Colors.indigo[900], fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                        const SizedBox(height: 2),
                        Text(car.name, 
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black), 
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                    Row(
                      children: [
                        Text("Rp ${car.price}", 
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orange, fontSize: 13)),
                        const Text("/hari", style: TextStyle(color: Colors.black45, fontSize: 10)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfile() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.indigo,
            child: Icon(Icons.person, size: 60, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text('Pengguna Demo', 
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black)),
          const Text('user@rental.com', style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 30),
          const Divider(),
          _buildProfileMenu(Icons.favorite_border, "Favorit Saya"),
          _buildProfileMenu(
            Icons.help_outline, 
            "Pusat Bantuan", 
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpCenterPage()));
            },
          ),
          _buildProfileMenu(
            Icons.settings_outlined, 
            "Pengaturan", 
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage()));
            },
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _logout(context),
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text("KELUAR", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[700],
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileMenu(IconData icon, String title, {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.indigo[900]),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
      trailing: const Icon(Icons.chevron_right, color: Colors.black26, size: 20),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [_buildHome(), const UserOrdersPage(), _buildProfile()];
    return Scaffold(
      backgroundColor: Colors.grey[50],
      // Gunakan ExtendBody agar konten bisa berada di belakang Navbar jika transparan
      extendBody: true,
      appBar: _index == 0 ? null : AppBar(
          title: Text(_index == 1 ? 'Pesanan Saya' : 'Profil Saya', 
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.indigo[900],
          elevation: 0,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
      body: pages[_index],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20)],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
          child: BottomNavigationBar(
            currentIndex: _index,
            onTap: (v) => setState(() => _index = v),
            backgroundColor: Colors.white,
            selectedItemColor: Colors.indigo[900],
            unselectedItemColor: Colors.black38,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), activeIcon: Icon(Icons.explore), label: 'Jelajah'),
              BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), activeIcon: Icon(Icons.receipt_long), label: 'Pesanan'),
              BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profil'),
            ],
          ),
        ),
      ),
    );
  }
}