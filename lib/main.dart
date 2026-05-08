import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:maskan_app/features/auth/HomeScreen.dart';
import 'package:maskan_app/features/auth/register_screen.dart';
import 'package:maskan_app/features/owner_dashboard/owner_Edit_propertis.dart';
import 'package:maskan_app/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    const MaterialApp( //      
      debugShowCheckedModeBanner: false,
      home: EditProfileScreen(),   
    ),
  );
}