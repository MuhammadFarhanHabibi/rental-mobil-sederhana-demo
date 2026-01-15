import 'dart:io';
import 'package:flutter/material.dart';
import '../../models/car_model.dart';
import 'booking_page.dart';

class CarDetailPage extends StatelessWidget {
  final Car car;
  const CarDetailPage({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // --- AREA KONTEN (SCROLLABLE) ---
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Gambar Utama dengan Slider (Carousel)
                _buildHeroImage(context),

                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 2. Info Nama & Harga
                      _buildHeaderSection(),
                      
                      const SizedBox(height: 32),
                      const Divider(thickness: 1),
                      const SizedBox(height: 24),

                      // 3. Spesifikasi (Fasilitas Dinamis)
                      const Text(
                        "Spesifikasi & Fasilitas",
                        style: TextStyle(
                          fontSize: 18, 
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      _buildSpecGrid(),

                      const SizedBox(height: 32),

                      // 4. Deskripsi
                      const Text(
                        "Tentang Mobil Ini",
                        style: TextStyle(
                          fontSize: 18, 
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Nikmati kenyamanan berkendara dengan ${car.name}. Unit kami selalu dalam kondisi prima, bersih, dan siap menemani perjalanan Anda baik di dalam maupun luar kota.',
                        style: const TextStyle(
                          fontSize: 15, 
                          color: Colors.black87, 
                          height: 1.6,
                        ),
                      ),
                      
                      const SizedBox(height: 140), // Ruang agar tidak tertutup tombol bawah
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 5. Tombol Kembali (Floating)
          _buildBackButton(context),

          // 6. Tombol Pesan (Sticky Bottom)
          _buildBottomAction(context),
        ],
      ),
    );
  }

  // WIDGET BARU: Mendukung Slider jika ada banyak foto
  Widget _buildHeroImage(BuildContext context) {
    // Memecah string path yang dipisahkan koma menjadi List
    List<String> images = car.imagePath?.split(',') ?? [];

    return Container(
      height: MediaQuery.of(context).size.height * 0.4,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(50)),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(50)),
        child: images.isEmpty
            ? const Icon(Icons.directions_car, size: 100, color: Colors.grey)
            : PageView.builder(
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      // Menampilkan gambar dari file path
                      Image.file(
                        File(images[index]), 
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => 
                          const Icon(Icons.broken_image, size: 50),
                      ),
                      // Indikator Posisi Foto (Contoh: 1 / 3)
                      if (images.length > 1)
                        Positioned(
                          bottom: 25,
                          right: 25,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "${index + 1} / ${images.length}",
                              style: const TextStyle(
                                color: Colors.white, 
                                fontSize: 12, 
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                car.brand.toUpperCase(),
                style: TextStyle(
                  color: Colors.indigo[900], 
                  fontWeight: FontWeight.bold, 
                  fontSize: 13, 
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                car.name,
                style: const TextStyle(
                  fontSize: 28, 
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.orange[50],
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            children: [
              Text(
                "Rp ${car.price}",
                style: const TextStyle(
                  color: Colors.orange, 
                  fontWeight: FontWeight.bold, 
                  fontSize: 18,
                ),
              ),
              const Text(
                "/ hari", 
                style: TextStyle(fontSize: 12, color: Colors.orange),
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildSpecGrid() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSpecItem(Icons.airline_seat_recline_normal, "${car.kursi} Kursi"),
            _buildSpecItem(Icons.settings, car.transmisi),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSpecItem(Icons.ac_unit, car.hasAc == 1 ? "AC Dingin" : "Non AC"),
            _buildSpecItem(Icons.local_gas_station, car.bahanBakar),
          ],
        ),
      ],
    );
  }

  Widget _buildSpecItem(IconData icon, String label) {
    return Container(
      width: 160, 
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.indigo, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label, 
              style: const TextStyle(
                fontSize: 14, 
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Positioned(
      top: 50,
      left: 20,
      child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: Colors.white, 
            shape: BoxShape.circle, 
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
          ),
          child: const Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
    );
  }

  Widget _buildBottomAction(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05), 
              blurRadius: 10, 
              offset: const Offset(0, -5),
            )
          ],
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo[900],
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 0,
          ),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => BookingPage(car: car)),
          ),
          child: const Text(
            "PESAN SEKARANG", 
            style: TextStyle(
              color: Colors.white, 
              fontWeight: FontWeight.bold, 
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}