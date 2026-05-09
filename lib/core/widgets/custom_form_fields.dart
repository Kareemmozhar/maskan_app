
 import 'package:flutter/material.dart';
import 'package:maskan_app/core/constants/app_colors.dart';

Widget buildCustomField({required String hint, required IconData icon, TextInputType keyboardType = TextInputType.text}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors. cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white10),
      ),
      child: TextField(
        textAlign: TextAlign.left,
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



  // 2. تصميم العناوين

   Widget buildLabel(String text) {
    return Container(
      alignment: Alignment.bottomLeft,
      padding: const EdgeInsets.only(bottom: 8, top: 20),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15, color: Color(0xFFAAAAAA)),
      ),
    );
  }


String userType = 'Male';

 Widget buildDropdownField() {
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
          items: <String>['Male', 'Female'].map((String value) {
            return DropdownMenuItem<String>(
              value: value, 
              child: Align(alignment: Alignment.centerLeft, child: Text(value))
            );
          }).toList(),
          onChanged: (val) => setState(() => userType = val!),
        ),
      ),
    );
  }

  
  void setState(String Function() param0) {
  }