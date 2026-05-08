import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../config/services/api_service.dart';
import '../../config/services/image_upload_service.dart';

class AddPropertyScreen extends StatefulWidget {
  const AddPropertyScreen({super.key});

  @override
  State<AddPropertyScreen> createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _descController = TextEditingController();
  List<File> _selectedImages = [];
  bool _isPublishing = false;

  // اختيار الصور من الموبايل
  Future<void> _pickImages() async {
    final pickedFiles = await ImagePicker().pickMultiImage();
    if (pickedFiles.isNotEmpty) {
      setState(() {
        _selectedImages = pickedFiles.map((e) => File(e.path)).toList();
      });
    }
  }

  void _publish() async {
    if (_selectedImages.isEmpty) return;
    setState(() => _isPublishing = true);

    try {
      // 1. رفع الصور لـ Cloudinary وأخذ الروابط
      List<String> imageUrls = await ImageUploadService().uploadPropertyImages(_selectedImages);

      // 2. حفظ البيانات كاملة في Firestore
      await ApiService().publishProperty(
        title: _titleController.text,
        price: double.parse(_priceController.text),
        location: "أسيوط", // كمثال
        description: _descController.text,
        imageUrls: imageUrls,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("تم النشر بنجاح!")));
        Navigator.pop(context); // العودة بعد النجاح
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      setState(() => _isPublishing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("إضافة شقة")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: _titleController, decoration: const InputDecoration(labelText: "عنوان الشقة")),
              TextField(controller: _priceController, decoration: const InputDecoration(labelText: "السعر"), keyboardType: TextInputType.number),
              TextField(controller: _descController, decoration: const InputDecoration(labelText: "الوصف"), maxLines: 3),
              const SizedBox(height: 20),
              ElevatedButton.icon(onPressed: _pickImages, icon: const Icon(Icons.image), label: Text("اختار ${_selectedImages.length} صور")),
              const SizedBox(height: 30),
              _isPublishing 
                ? const CircularProgressIndicator() 
                : ElevatedButton(onPressed: _publish, child: const Text("نشر الآن")),
            ],
          ),
        ),
      ),
    );
  }
}