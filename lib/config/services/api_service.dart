import 'firebase_service.dart';
import 'endpoint.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class ApiService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseService _authService = FirebaseService();

  // نشر العقار وربطه بالمالك عن طريق الـ ownerId
  Future<void> publishProperty({
    required String title,
    required double price,
    required String location,
    required String description,
    required List<String> imageUrls,
  }) async {
    await _firestore.collection(Endpoints.propertiesCollection).add({
      'title': title,
      'price': price,
      'location': location,
      'description': description,
      'images': imageUrls, 
      'ownerId': _authService.currentUid, // مفتاح الربط
      'createdAt': FieldValue.serverTimestamp(),
    });
  }



  // جلب العقارات للرئيسية (للطالب)
  Stream<QuerySnapshot> fetchAllProperties() {
    return _firestore.collection(Endpoints.propertiesCollection)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }



  // جلب عقارات المالك الحالي فقط (للداش بورد)
  Stream<QuerySnapshot> fetchMyProperties() {
    return _firestore.collection(Endpoints.propertiesCollection)
        .where('ownerId', isEqualTo: _authService.currentUid)
        .snapshots();
  }
}