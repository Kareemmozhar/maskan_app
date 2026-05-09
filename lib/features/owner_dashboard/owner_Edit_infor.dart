import 'package:flutter/material.dart';
import 'package:maskan_app/core/constants/app_colors.dart';
import 'package:maskan_app/core/widgets/_buildSaveButton.dart';
import 'package:maskan_app/core/widgets/custom_form_fields.dart';
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Stack(
        children: [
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
                        "  Editing Profile",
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

                        buildLabel("Phone Number"),
                        buildCustomField(hint: "01xxxxxxxxx", icon: Icons.phone_android_outlined, keyboardType: TextInputType.phone),

                        buildLabel("Address"),
                        buildCustomField(hint: "Enter your address", icon: Icons.home_filled),

                        buildLabel("National ID"), // أو ID Number
                        buildCustomField(hint: "Enter your ID number", icon: Icons.badge_outlined), // قمت بتغيير الأيقونة لـ badge لتناسب "البطاقة" أكثر


                        buildLabel("Gender"),
                        buildDropdownField(),

                        const SizedBox(height: 40),

                        // Save Button
                        buildSaveButton(),
                        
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
      bottomNavigationBar: buildBottomNav(),
    );
  }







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


 

}
