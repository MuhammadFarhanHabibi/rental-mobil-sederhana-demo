import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../../models/car_model.dart';
import '../../db/database_helper.dart';
import 'package:flutter/material.dart';

class CarCrudPage extends StatefulWidget {
  const CarCrudPage({super.key});

  @override
  _CarCrudPageState createState() => _CarCrudPageState();
}

class _CarCrudPageState extends State<CarCrudPage> {
  final nameCtrl = TextEditingController();
  final brandCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  
  File? imageFile;

  // State untuk spesifikasi manual
  String selectedTransmisi = "Manual";
  String selectedBBM = "Bensin";
  int selectedSeats = 5;
  bool isAcActive = true;

  Future pickImage() async {
    final pick = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pick != null) {
      setState(() {
        imageFile = File(pick.path);
      });
    }
  }

  saveCar() async {
    if (nameCtrl.text.isEmpty || priceCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Nama dan Harga harus diisi!"), backgroundColor: Colors.red),
      );
      return;
    }

    Car car = Car(
      name: nameCtrl.text,
      brand: brandCtrl.text,
      price: int.parse(priceCtrl.text),
      imagePath: imageFile?.path,
      transmisi: selectedTransmisi,
      bahanBakar: selectedBBM,
      kursi: selectedSeats,
      hasAc: isAcActive ? 1 : 0, // Simpan sebagai int 1 atau 0
    );

    await DatabaseHelper.insertCar(car);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mobil berhasil ditambahkan!"), backgroundColor: Colors.green),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Tambah Armada Baru", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.indigo[800],
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("FOTO MOBIL", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
            const SizedBox(height: 10),
            _buildImagePicker(),
            
            const SizedBox(height: 25),
            const Text("INFORMASI DASAR", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
            const SizedBox(height: 15),
            _buildTextField(controller: nameCtrl, label: "Nama Mobil", hint: "Toyota Avanza", icon: Icons.directions_car),
            const SizedBox(height: 16),
            _buildTextField(controller: brandCtrl, label: "Brand / Merk", hint: "Toyota", icon: Icons.branding_watermark),
            const SizedBox(height: 16),
            _buildTextField(controller: priceCtrl, label: "Harga Sewa / Hari", hint: "350000", icon: Icons.money, isNumber: true),

            const SizedBox(height: 30),
            const Text("SPESIFIKASI & FASILITAS", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(child: _buildDropdownLabel("Transmisi", selectedTransmisi, ["Manual", "Matic"], (val) => setState(() => selectedTransmisi = val!))),
                const SizedBox(width: 15),
                Expanded(child: _buildDropdownLabel("BBM", selectedBBM, ["Bensin", "Diesel"], (val) => setState(() => selectedBBM = val!))),
              ],
            ),
            
            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Fasilitas AC", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                      Switch(
                        value: isAcActive,
                        activeColor: Colors.indigo,
                        onChanged: (val) => setState(() => isAcActive = val),
                      ),
                    ],
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Jumlah Kursi", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                      DropdownButton<int>(
                        value: selectedSeats,
                        dropdownColor: Colors.white,
                        items: [2, 4, 5, 7, 8].map((int val) {
                          return DropdownMenuItem<int>(
                            value: val,
                            child: Text("$val Kursi", style: const TextStyle(color: Colors.black)),
                          );
                        }).toList(),
                        onChanged: (val) => setState(() => selectedSeats = val!),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePicker() {
    return GestureDetector(
      onTap: pickImage,
      child: Container(
        height: 180,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.indigo.withOpacity(0.1), width: 2),
        ),
        child: imageFile == null
            ? const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_a_photo, size: 40), Text("Pilih Foto", style: TextStyle(color: Colors.black54))])
            : ClipRRect(borderRadius: BorderRadius.circular(18), child: Image.file(imageFile!, fit: BoxFit.cover)),
      ),
    );
  }

  Widget _buildTextField({required TextEditingController controller, required String label, required String hint, required IconData icon, bool isNumber = false}) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.black54),
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.indigo),
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.grey[300]!)),
      ),
    );
  }

  Widget _buildDropdownLabel(String label, String value, List<String> items, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey[300]!)),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: Colors.white,
              items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)))).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo[800], shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
        onPressed: saveCar,
        child: const Text("SIMPAN ARMADA", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }
}