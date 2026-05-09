import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:maskan_app/config/services/endpoint.dart';
import 'package:maskan_app/config/services/firebase_service.dart';
import 'package:maskan_app/core/constants/app_colors.dart';
import 'package:maskan_app/features/auth/AddPropertyScreen.dart';

class OwnerDashboardPage extends StatelessWidget {
  final FirebaseService _authService = FirebaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(title: const Text("لوحة التحكم"), backgroundColor: Colors.transparent),
      body: StreamBuilder<DocumentSnapshot>(
        // بنجيب بيانات المالك الحالية من Firestore
        stream: FirebaseFirestore.instance.collection(Endpoints.usersCollection).doc(_authService.currentUid).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          var userData = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // عرض البيانات الشخصية
                _buildInfoCard(userData['name'], userData['email'], userData['phone']),
                const SizedBox(height: 20),
                
                // أزرار التحكم
                Row(
                  children: [
                    Expanded(child: _buildActionBtn("تعديل الباسورد", Icons.lock_reset, () {
                      // وجهه لصفحة owner_edit_seting اللي عملناها
                    })),
                    const SizedBox(width: 10),
                    Expanded(child: _buildActionBtn("تعديل البروفايل", Icons.edit, () {
                      // وجهه لصفحة تعديل باقي البيانات
                    })),
                  ],
                ),
                const SizedBox(height: 30),
                const Text("عقاراتي المعروضة", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                
                // زر إضافة شقة جديدة
                ElevatedButton.icon(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddPropertyPage())),
                  icon: const Icon(Icons.add, color: Colors.black),
                  label: const Text("إضافة شقة جديدة", style: TextStyle(color: Colors.black)),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryNeon),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoCard(String name, String email, String phone) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: AppColors.cardColor, borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          ListTile(leading: const Icon(Icons.person, color: AppColors.primary), title: Text(name, style: const TextStyle(color: Colors.white))),
          ListTile(leading: const Icon(Icons.email, color: AppColors.primary), title: Text(email, style: const TextStyle(color: Colors.white))),
          ListTile(leading: const Icon(Icons.phone, color: AppColors.primary), title: Text(phone, style: const TextStyle(color: Colors.white))),
        ],
      ),
    );
  }

  Widget _buildActionBtn(String title, IconData icon, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(title, style: const TextStyle(fontSize: 12)),
      style: ElevatedButton.styleFrom(backgroundColor: Colors.white10),
    );
  }
}