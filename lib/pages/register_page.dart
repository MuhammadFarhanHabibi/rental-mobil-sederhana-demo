import 'package:flutter/material.dart';
import '../utils/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmPassCtrl = TextEditingController(); 
  bool _obscureText = true;

  void _register() async {
    if (emailCtrl.text.isEmpty || passCtrl.text.isEmpty) {
      _showSnackBar("Harap isi semua bidang", Colors.orange);
      return;
    }
    
    if (passCtrl.text != confirmPassCtrl.text) {
      _showSnackBar("Password tidak cocok", Colors.red);
      return;
    }

    final success = await AuthService.register(emailCtrl.text.trim(), passCtrl.text.trim());
    
    if (success) {
      if (mounted) {
        _showSnackBar("Pendaftaran berhasil!", Colors.green);
        Navigator.pop(context);
      }
    } else {
      if (mounted) {
        _showSnackBar("Email sudah terdaftar atau terjadi kesalahan", Colors.red);
      }
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.indigo),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              "Buat Akun Baru",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.indigo[900],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Daftar sekarang untuk mulai menyewa mobil impian Anda.",
              style: TextStyle(color: Colors.black87, fontSize: 16), // Dipertebal warnanya
            ),
            const SizedBox(height: 40),

            _buildTextField(
              controller: emailCtrl,
              label: "Alamat Email",
              hint: "contoh@mail.com",
              icon: Icons.email_outlined,
            ),
            const SizedBox(height: 20),

            _buildTextField(
              controller: passCtrl,
              label: "Password",
              hint: "Minimal 5 karakter",
              icon: Icons.lock_outline,
              isPassword: true,
            ),
            const SizedBox(height: 20),

            _buildTextField(
              controller: confirmPassCtrl,
              label: "Konfirmasi Password",
              hint: "Ketik ulang password",
              icon: Icons.lock_reset_outlined,
              isPassword: true,
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _register,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo[800],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  "DAFTAR SEKARANG",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Sudah punya akun?", style: TextStyle(color: Colors.black87)),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Masuk",
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black), // Label Hitam
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: isPassword ? _obscureText : false,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold), 
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.black38), // Hint tetap abu lembut
            prefixIcon: Icon(icon, color: Colors.indigo),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(_obscureText ? Icons.visibility : Icons.visibility_off, color: Colors.black),
                    onPressed: () => setState(() => _obscureText = !_obscureText),
                  )
                : null,
            filled: true,
            fillColor: const Color.fromARGB(255, 245, 245, 245),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.black),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.indigo, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}