
  // 5. زر الحفظ المتوهج
  import 'package:flutter/material.dart';
import 'package:maskan_app/core/constants/app_colors.dart';

Widget buildSaveButton() {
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
        child: const Text("Save Changes ", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }




  // 6. شريط التنقل السفلي الاحترافي
  Widget buildBottomNav() {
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
