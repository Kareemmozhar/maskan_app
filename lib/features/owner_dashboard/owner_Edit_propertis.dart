import 'package:flutter/material.dart';
import 'package:maskan_app/core/constants/app_colors.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  String userType = 'ذكر';
  
  // الألوان الخاصة بالثيم الجديد
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Stack(
        children: [
          // خلفية باهتة (اختياري: صورة أو تدرج لوني)
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [AppColors. primaryNeon, Colors.transparent],
                    center: Alignment.topCenter,
                    radius: 1.2,
                  ),
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.home_outlined, color: AppColors.accentNeon, size: 28),
                      Text(
                        "تعديل الملف الشخصي",
                        style: TextStyle(
                          fontSize:20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryText,
                          shadows: [Shadow(color: AppColors.primaryNeon, blurRadius: 10)],
                        ),
                      ),
                      const SizedBox(width: 28), // للتوازن
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        
                        // Profile Image Uploader
                        _buildImagePicker(),

                        const SizedBox(height: 30),

                        // Form Fields
                        _buildLabel("الاسم الكامل"),
                        _buildCustomField(hint: "أدخل اسمك هنا", icon: Icons.person_outline),

                        _buildLabel("رقم الهاتف"),
                        _buildCustomField(hint: "01xxxxxxxxx", icon: Icons.phone_android_outlined, keyboardType: TextInputType.phone),

                        _buildLabel(" العنوان"),
                        _buildCustomField(hint: "ادخل العنوان", icon: Icons.home_filled),

                            _buildLabel(" رقم البطاقه"),
                        _buildCustomField(hint: "ادخل رقم البطاقه", icon: Icons.card_giftcard_outlined),


                        _buildLabel("النوع"),
                        _buildDropdownField(),

                        const SizedBox(height: 40),

                        // Save Button
                        _buildSaveButton(),
                        
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      
      // Bottom Navigation Bar
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // 1. تصميم اختيار الصورة المتوهج
  Widget _buildImagePicker() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color:AppColors. primaryNeon, width: 2),
            boxShadow: [
              BoxShadow(color:AppColors. primaryNeon.withOpacity(0.5), blurRadius: 20, spreadRadius: 2),
            ],
          ),
          child: CircleAvatar(
            backgroundColor:AppColors. cardColor,
            child: Icon(Icons.camera_enhance_outlined, size: 40, color:AppColors. accentNeon),
          ),
        ),
        Positioned(
          bottom: 5,
          right: 5,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: AppColors.accentNeon, shape: BoxShape.circle),
            child: const Icon(Icons.add, color: Colors.white, size: 20),
          ),
        ),
      ],
    );
  }

  // 2. تصميم العناوين
  Widget _buildLabel(String text) {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(bottom: 8, top: 20),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15, color: Color(0xFFAAAAAA)),
      ),
    );
  }

  // 3. تصميم حقول الإدخال (Neon Style)
  Widget _buildCustomField({required String hint, required IconData icon, TextInputType keyboardType = TextInputType.text}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors. cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white10),
      ),
      child: TextField(
        textAlign: TextAlign.right,
        keyboardType: keyboardType,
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



  // 4. تصميم القائمة المنسدلة
  Widget _buildDropdownField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: userType,
          dropdownColor:AppColors. cardColor,
          isExpanded: true,
          icon: Icon(Icons.arrow_drop_down, color: AppColors. primaryNeon),
          style: const TextStyle(color: Colors.white, fontFamily: 'Cairo'),
          items: <String>['ذكر', 'انثي'].map((String value) {
            return DropdownMenuItem<String>(
              value: value, 
              child: Align(alignment: Alignment.centerRight, child: Text(value))
            );
          }).toList(),
          onChanged: (val) => setState(() => userType = val!),
        ),
      ),
    );
  }



  // 5. زر الحفظ المتوهج
  Widget _buildSaveButton() {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(colors: [AppColors.primaryNeon, AppColors.accentNeon]),
        boxShadow: [
          BoxShadow(color:AppColors. primaryNeon.withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 8)),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        onPressed: () {},
        child: const Text("حفظ التغييرات", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }




  // 6. شريط التنقل السفلي الاحترافي
  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05), width: 1)),
      ),
      child: BottomNavigationBar(
        backgroundColor: AppColors.bgColor,
        type: BottomNavigationBarType.fixed,
        selectedItemColor:AppColors. accentNeon,
        unselectedItemColor: Colors.white38,
        showUnselectedLabels: true,
        currentIndex: 0,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "الملف الشخصي"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_rounded), label: "الحجوزات"),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline_rounded), label: "الرسائل"),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: "إضافة عقار"),
        ],
      ),
    );
  }
}