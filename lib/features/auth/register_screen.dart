// import 'package:flutter/material.dart';
// import '../../config/services/firebase_service.dart';
// import 'success_page.dart'; // تأكد إنك عملت الملف ده زي ما شرحنا فوق

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
  
//   bool _isLoading = false; // عشان نظهر     

//   void _signUp() async {
//     setState(() => _isLoading = true);
//     try {
//       // استدعاء السيرفس اللي عملناها
//       await FirebaseService().registerUser(
//         name: _nameController.text.trim(),
//         email: _emailController.text.trim(),
//         password: _passwordController.text.trim(),
//         role: "owner", // بنسجل كـ مالك عقار
//       );

//       // لو نجح، انقل المستخدم لصفحة النجاح
//       if (mounted) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//             builder: (context) => SuccessPage(
//               name: _nameController.text,
//               email: _emailController.text,
//             ),
//           ),
//         );
//       }
//     } catch (e) {
//       // لو حصل خطأ (مثلاً إيميل مستخدم قبل كدة)
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("حدث خطأ: ${e.toString()}")),
//       );
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("تسجيل مالك جديد")),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               const Icon(Icons.real_estate_agent, size: 80, color: Colors.blue),
//               const SizedBox(height: 20),
              
//               // حقل الاسم
//               TextField(
//                 controller: _nameController,
//                 decoration: const InputDecoration(
//                   labelText: "الاسم بالكامل",
//                   border: OutlineInputBorder(),
//                   prefixIcon: Icon(Icons.person),
//                 ),
//               ),
//               const SizedBox(height: 15),

//               // حقل الإيميل
//               TextField(
//                 controller: _emailController,
//                 decoration: const InputDecoration(
//                   labelText: "البريد الإلكتروني",
//                   border: OutlineInputBorder(),
//                   prefixIcon: Icon(Icons.email),
//                 ),
//               ),
//               const SizedBox(height: 15),

//               // حقل الباسورد
//               TextField(
//                 controller: _passwordController,
//                 obscureText: true, // عشان الباسورد يظهر نقط
//                 decoration: const InputDecoration(
//                   labelText: "كلمة المرور",
//                   border: OutlineInputBorder(),
//                   prefixIcon: Icon(Icons.lock),
//                 ),
//               ),
//               const SizedBox(height: 30),

//               // زرار التسجيل
//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   onPressed: _isLoading ? null : _signUp,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue,
//                     foregroundColor: Colors.white,
//                   ),
//                   child: _isLoading 
//                     ? const CircularProgressIndicator(color: Colors.white) 
//                     : const Text("إنشاء الحساب", style: TextStyle(fontSize: 18)),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }