import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../db/database_helper.dart';
import '../../models/car_model.dart';
import '../../models/order_model.dart';

class BookingPage extends StatefulWidget {
  final Car car;
  const BookingPage({super.key, required this.car});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final daysCtrl = TextEditingController();
  int total = 0;
  String? username;

  @override
  void initState() {
    super.initState();
    _getUser();
    daysCtrl.addListener(_calculateTotal);
  }

  @override
  void dispose() {
    daysCtrl.dispose();
    super.dispose();
  }

  void _getUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString('username') ?? "Guest";
    });
  }

  void _calculateTotal() {
    final days = int.tryParse(daysCtrl.text) ?? 0;
    setState(() {
      total = days * widget.car.price;
    });
  }

  void _confirmBooking() async {
    if (daysCtrl.text.isEmpty || total <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Masukkan durasi sewa yang valid"),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final order = Order(
      name: username!,
      car: widget.car.name,
      days: int.parse(daysCtrl.text),
      total: total,
      createdAt: DateTime.now().toIso8601String(),
    );

    await DatabaseHelper.insertOrder(order);

    if (mounted) {
      _showSuccessDialog();
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.green, size: 80),
            const SizedBox(height: 20),
            const Text("Booking Berhasil!", 
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("Pesanan Anda telah masuk ke sistem Rohman Trans.", 
              textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo[900],
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text("KEMBALI KE BERANDA", 
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Konfirmasi Sewa", 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- SECTION 1: INFO MOBIL ---
            const _SectionTitle(title: "Mobil Pilihan"),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Container(
                      width: 90,
                      height: 70,
                      color: Colors.indigo[50],
                      child: widget.car.imagePath != null 
                        ? Image.file(File(widget.car.imagePath!), fit: BoxFit.cover)
                        : const Icon(Icons.directions_car, color: Colors.indigo),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.car.brand ?? "Brand", 
                          style: TextStyle(color: Colors.indigo[900], fontWeight: FontWeight.bold, fontSize: 12)),
                        Text(widget.car.name, 
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        Text("Rp ${widget.car.price} / hari", 
                          style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // --- SECTION 2: DURASI SEWA (PERBAIKAN WARNA INPUT) ---
            const _SectionTitle(title: "Detail Sewa"),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.indigo.withOpacity(0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Berapa lama Anda akan menyewa?", 
                    style: TextStyle(color: Colors.black54, fontSize: 14)),
                  const SizedBox(height: 15),
                  TextField(
                    controller: daysCtrl,
                    keyboardType: TextInputType.number,
                    // WARNA TEKS INPUT DISET KE HITAM AGAR TERLIHAT JELAS
                    style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                    decoration: InputDecoration(
                      labelText: "Durasi (Hari)",
                      labelStyle: const TextStyle(color: Colors.indigo),
                      hintText: "Contoh: 3",
                      hintStyle: const TextStyle(color: Colors.black26),
                      prefixIcon: const Icon(Icons.calendar_month, color: Colors.indigo),
                      filled: true,
                      fillColor: Colors.grey[50],
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.grey[200]!),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(color: Colors.indigo, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // --- SECTION 3: RINGKASAN PEMBAYARAN ---
            const _SectionTitle(title: "Ringkasan Pembayaran"),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.indigo[900],
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                children: [
                  _buildPaymentRow("Harga Sewa", "Rp ${widget.car.price} x ${daysCtrl.text.isEmpty ? '0' : daysCtrl.text}", Colors.white70),
                  _buildPaymentRow("Biaya Layanan", "Gratis", Colors.white70),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(color: Colors.white24, thickness: 1),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total Bayar", 
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                      Text("Rp $total", 
                        style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // --- TOMBOL KONFIRMASI ---
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo[900],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  elevation: 0,
                ),
                onPressed: _confirmBooking,
                child: const Text("KONFIRMASI SEWA SEKARANG", 
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentRow(String label, String value, Color textColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: textColor, fontSize: 14)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(title, 
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
    );
  }
}