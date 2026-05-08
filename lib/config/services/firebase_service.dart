import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'endpoint.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String get currentUid => _auth.currentUser?.uid ?? "";

  // الدالة المحدثة لتشمل البيانات الجديدة
  Future<void> registerUser({
    required String email, 
    required String password, 
    required String name, 
    required String role,
    required String address,      // العنوان
    required String phone,        // رقم التليفون
    required String nationalId,   // رقم البطاقة
    required String gender,       // النوع (ذكر/أنثى)
  }) async {
    // 1. إنشاء الحساب في Firebase Authentication
    UserCredential credential = await _auth.createUserWithEmailAndPassword(
      email: email, 
      password: password
    );

    // 2. حفظ كل البيانات الشخصية في Firestore
    await _firestore.collection(Endpoints.usersCollection).doc(credential.user!.uid).set({
      'uid': credential.user!.uid,
      'name': name,
      'email': email,
      'role': role,           // "owner" أو "student"
      'address': address,     // العنوان
      'phone': phone,         // رقم التليفون
      'nationalId': nationalId, // رقم البطاقة
      'gender': gender,       // ذكر أو أنثى
      'createdAt': FieldValue.serverTimestamp(), // وقت التسجيل
    });
  }






  // دالة تحديث بيانات البروفايل (ما عدا الإيميل والباسورد)
  Future<void> updateProfileData({
    required String name,
    required String address,
    required String phone,
    required String nationalId,
    required String gender,
  }) async {
    try {
      await _firestore
          .collection(Endpoints.usersCollection)
          .doc(currentUid) // بيعدل بناءً على الـ UID بتاع الشخص اللي مسجل دخول
          .update({
        'name': name,
        'address': address,
        'phone': phone,
        'nationalId': nationalId,
        'gender': gender,
        'lastUpdate': FieldValue.serverTimestamp(), // بيسجل وقت التعديل
      });
    } catch (e) {
      print("خطأ أثناء تحديث البيانات: $e");
      rethrow;
    }
  }



}