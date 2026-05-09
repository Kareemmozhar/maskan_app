import 'package:flutter/material.dart';
import 'package:maskan_app/core/constants/app_colors.dart';
import 'package:maskan_app/core/widgets/_buildSaveButton.dart';
import 'package:maskan_app/core/widgets/custom_form_fields.dart';
class EditSetingScreen extends StatefulWidget {
  const EditSetingScreen({super.key});

  @override
  State<EditSetingScreen> createState() => _EditSetingScreenState();
}

class _EditSetingScreenState extends State<EditSetingScreen> {
  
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
                        "  Editing Seting",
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

                        const SizedBox(height: 30),

                        buildLabel("Email"),
                        buildCustomField(hint: "Enter your New Emile", icon: Icons.phone_android_outlined, keyboardType: TextInputType.phone),

                        buildLabel("password"),
                        buildCustomField(hint: "Enter your New password", icon: Icons.home_filled),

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







 

}
