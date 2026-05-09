import 'package:flutter/material.dart';
import 'package:maskan_app/config/services/firebase_service.dart';
import 'package:maskan_app/core/constants/app_colors.dart';
import 'package:maskan_app/features/auth/success_page.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  // 1. الكنترولرز لجميع الحقول المطلوبة
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _nationalIdController = TextEditingController();

  // 2. المتغيرات للقيم المختارة
  String _selectedRole = 'owner'; // أو 'student'
  String _selectedGender = 'Male';
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  final FirebaseService _authService = FirebaseService();

  // 3. دالة التسجيل الأساسية
  Future<void> _handleRegister() async {
    // التأكد من ملء جميع الحقول (تحقق بسيط)
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty || _nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("برجاء ملء الحقول الأساسية")),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      // نداء الدالة المحدثة من الـ FirebaseService الخاصة بك
      // 1. نداء دالة التسجيل اللي في الـ FirebaseService
await _authService.registerUser(
  email: _emailController.text.trim(),
  password: _passwordController.text.trim(),
  name: _nameController.text.trim(),
  role: _selectedRole,
  address: _addressController.text.trim(),
  phone: _phoneController.text.trim(),
  nationalId: _nationalIdController.text.trim(),
  gender: _selectedGender,
);

// 2. التوجيه لصفحة الداش بورد (بعد نجاح التسجيل)
if (mounted) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) =>  OwnerDashboardPage()), // الصفحة اللي عرضتلك كودها فوق
    (route) => false, // عشان يقفل صفحة الريجيستر وميقدرش يرجع لها بالـ Back
  );
}

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ تم إنشاء الحساب وحفظ البيانات بنجاح")),
      );
      
      // هنا ممكن تنقله لصفحة الداش بورد بعد النجاح
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ خطأ أثناء التسجيل: $e")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        title: const Text("إنشاء حساب جديد", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildInputField(controller: _nameController, hint: "الاسم الكامل", icon: Icons.person),
            _buildInputField(controller: _emailController, hint: "البريد الإلكتروني", icon: Icons.email, type: TextInputType.emailAddress),
            
            // حقل الباسورد هارد كودد للتحكم في العين
            _buildPasswordStaticField(),

            _buildInputField(controller: _addressController, hint: "العنوان", icon: Icons.location_on),
            _buildInputField(controller: _phoneController, hint: "رقم الهاتف", icon: Icons.phone, type: TextInputType.phone),
            _buildInputField(controller: _nationalIdController, hint: "الرقم القومي", icon: Icons.badge, type: TextInputType.number),

            const SizedBox(height: 10),
            
            // اختيار النوع والدور
            Row(
              children: [
                Expanded(child: _buildDropdown("الدور", ['owner', 'student'], _selectedRole, (val) => setState(() => _selectedRole = val!))),
                const SizedBox(width: 10),
                Expanded(child: _buildDropdown("الجنس", ['Male', 'Female'], _selectedGender, (val) => setState(() => _selectedGender = val!))),
              ],
            ),

            const SizedBox(height: 30),

            // زر التسجيل
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _handleRegister,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryNeon,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: _isLoading 
                  ? const CircularProgressIndicator(color: Colors.white) 
                  : const Text("تسجيل الحساب", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widgets مساعدة للتنسيق ---

  Widget _buildInputField({required TextEditingController controller, required String hint, required IconData icon, TextInputType type = TextInputType.text}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(color: AppColors.cardColor, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.white10)),
      child: TextField(
        controller: controller,
        keyboardType: type,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: AppColors.primaryNeon, size: 20),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    );
  }

  Widget _buildPasswordStaticField() {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(color: AppColors.cardColor, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.white10)),
      child: TextField(
        controller: _passwordController,
        obscureText: !_isPasswordVisible,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.lock_outline, color: AppColors.primary, size: 20),
          suffixIcon: IconButton(
            icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off, color: Colors.white24, size: 20),
            onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
          ),
          hintText: "كلمة المرور",
          hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items, String value, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(color: AppColors.cardColor, borderRadius: BorderRadius.circular(12)),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: AppColors.cardColor,
              style: const TextStyle(color: Colors.white),
              items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}