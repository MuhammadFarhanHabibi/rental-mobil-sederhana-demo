import 'package:flutter/material.dart';

class LaporanBulananPage extends StatelessWidget {
  const LaporanBulananPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Laporan Bulanan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo[900],
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- RINGKASAN TOTAL ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.indigo[50],
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.indigo[200]!),
              ),
              child: Column(
                children: [
                  const Text(
                    "Total Pendapatan Bulan Ini",
                    style: TextStyle(color: Colors.black87, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Rp 15.400.000",
                    style: TextStyle(
                      color: Colors.indigo[900],
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Rincian Transaksi",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 15),

            // --- DAFTAR TRANSAKSI SEDERHANA ---
            _buildReportItem("Avanza - B 1234 ABC", "12 Des 2023", "Rp 350.000"),
            _buildReportItem("Innova - B 5678 DEF", "14 Des 2023", "Rp 600.000"),
            _buildReportItem("Fortuner - B 9999 GHI", "15 Des 2023", "Rp 1.200.000"),
            _buildReportItem("Xpander - B 4321 JKL", "18 Des 2023", "Rp 450.000"),
            _buildReportItem("Brio - B 2222 MNO", "20 Des 2023", "Rp 300.000"),
          ],
        ),
      ),
    );
  }

  // Widget Helper untuk Baris Laporan
  Widget _buildReportItem(String carName, String date, String amount) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                carName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                date,
                style: const TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ],
          ),
          Text(
            amount,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}