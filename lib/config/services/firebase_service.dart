import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'endpoint.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // الحصول على الـ UID الخاص بالمستخدم الحالي
  String get currentUid => _auth.currentUser?.uid ?? "";

  // تسجيل مستخدم جديد (مالك أو طالب)
  Future<void> registerUser({
    required String email, 
    required String password, 
    required String name, 
    required String role
  }) async {
    UserCredential credential = await _auth.createUserWithEmailAndPassword(
      email: email, 
      password: password
    );

    // حفظ البيانات الشخصية في Firestore
    await _firestore.collection(Endpoints.usersCollection).doc(credential.user!.uid).set({
      'uid': credential.user!.uid,
      'name': name,
      'email': email,
      'role': role, // "owner" أو "student"
    });
  }
}