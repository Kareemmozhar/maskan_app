import 'package:flutter/material.dart';
import 'package:maskan_app/features/auth/AddPropertyScreen.dart';

class SuccessPage extends StatelessWidget {
  final String name;
  final String email;

  const SuccessPage({super.key, required this.name, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E), // لون غامق يتماشى مع تصميمك
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline, color: Colors.greenAccent, size: 100),
            const SizedBox(height: 20),
            const Text("تم التسجيل بنجاح!", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("أهلاً بك يا $name", style: const TextStyle(color: Colors.white70, fontSize: 18)),
            Text("إيميلك: $email", style: const TextStyle(color: Colors.white54, fontSize: 16)),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
              onPressed: () => Navigator.pop(context),
              child: const Text("العودة للتطبيق"),
            ),

            ElevatedButton(
  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddPropertyScreen()),
    );
  },
  child: const Text("إضافة شقة جديدة للـ Database"),
),
          ],
        ),
      ),
    );
  }
}