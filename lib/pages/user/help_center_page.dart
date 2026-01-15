import 'package:flutter/material.dart';

class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Pusat Bantuan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo[900],
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              "Pertanyaan Populer",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 8),
            const Text(
              "Temukan jawaban cepat untuk kendala Anda.",
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),

            // FAQ List
            _buildFaqItem(
              "Bagaimana cara memesan mobil?",
              "Pilih mobil yang Anda inginkan di halaman Jelajah, tentukan tanggal sewa, lalu tekan tombol 'Sewa Sekarang'.",
            ),
            _buildFaqItem(
              "Apa syarat penyewaan mobil?",
              "Anda wajib memiliki SIM A yang masih aktif dan memberikan kartu identitas (KTP) sebagai jaminan saat serah terima unit.",
            ),
            _buildFaqItem(
              "Bagaimana jika terjadi kerusakan?",
              "Segera hubungi admin melalui kontak bantuan. Biaya perbaikan akan disesuaikan dengan jenis kerusakan dan polis asuransi yang berlaku.",
            ),
            _buildFaqItem(
              "Apakah bisa membatalkan pesanan?",
              "Pembatalan dapat dilakukan maksimal 24 jam sebelum waktu sewa dimulai tanpa dikenakan biaya tambahan.",
            ),

            const SizedBox(height: 40),

            // Kontak Kami Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.indigo[50],
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.indigo[100]!),
              ),
              child: Column(
                children: [
                  const Text(
                    "Masih butuh bantuan?",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Tim kami siap membantu Anda kapan saja.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Logika hubungi via WhatsApp atau Telepon
                      },
                      icon: const Icon(Icons.chat_bubble_outline, color: Colors.white),
                      label: const Text(
                        "HUBUNGI ADMIN",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo[900],
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget FAQ bergaya ExpansionTile
  Widget _buildFaqItem(String question, String answer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 14),
        ),
        iconColor: Colors.indigo[900],
        collapsedIconColor: Colors.black45,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              answer,
              style: const TextStyle(color: Colors.black87, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}