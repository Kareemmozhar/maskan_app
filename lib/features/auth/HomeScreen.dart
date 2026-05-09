import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:maskan_app/config/services/api_service.dart';
import 'package:maskan_app/core/constants/app_colors.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ApiService _apiService = ApiService();

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        title: const Text("العقارات المتاحة", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        // استخدام الدالة اللي بتجيب كل الشقق مرتبة بالأحدث
        stream: _apiService.fetchAllProperties(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primary));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("لا توجد عقارات معروضة حالياً", style: TextStyle(color: Colors.white54)),
            );
          }

          final properties = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: properties.length,
            itemBuilder: (context, index) {
              var data = properties[index].data() as Map<String, dynamic>;

              return _buildPropertyCard(
                title: data['title'] ?? 'بدون عنوان',
                price: data['price'].toString(),
                location: data['location'] ?? 'غير محدد',
                imageUrl: (data['images'] != null && data['images'].isNotEmpty) 
                    ? data['images'][0] 
                    : "https://via.placeholder.com/150", // صورة افتراضية لو مفيش صور
              );
            },
          );
        },
      ),
    );
  }

  // تصميم الكارت الخاص بكل شقة
  Widget _buildPropertyCard({required String title, required String price, required String location, required String imageUrl}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // عرض صورة الشقة
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.network(
              imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    Text("$price ج.م", style: const TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.white38, size: 16),
                    const SizedBox(width: 5),
                    Text(location, style: const TextStyle(color: Colors.white38, fontSize: 14)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}