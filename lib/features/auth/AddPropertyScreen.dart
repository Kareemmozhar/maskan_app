import 'dart:typed_data'; // ضروري للـ Uint8List
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io'; // للموبايل فقط
import 'package:flutter/foundation.dart' show kIsWeb; // للتحقق من النوع
import 'package:maskan_app/config/services/api_service.dart';
import 'package:maskan_app/config/services/image_upload_service.dart';
import 'package:maskan_app/core/constants/app_colors.dart';



class AddPropertyPage extends StatefulWidget {
  const AddPropertyPage({super.key});

  @override
  State<AddPropertyPage> createState() => _AddPropertyPageState();
}

class _AddPropertyPageState extends State<AddPropertyPage> {
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _locationController = TextEditingController();
  final _descController = TextEditingController();
  
  final ApiService _apiService = ApiService();
  final ImageUploadService _imageService = ImageUploadService();
  final ImagePicker _picker = ImagePicker();

  // تعديل: تخزين الصور كـ XFile للرفع، و Uint8List للعرض (حل مشكلة الويب)
  List<XFile> _selectedXFiles = []; 
  List<Uint8List> _displayImages = []; 

  bool _isLoading = false;

  // دالة اختيار الصور المعدلة
  Future<void> _pickImages() async {
    try {
      final List<XFile> images = await _picker.pickMultiImage();
      if (images.isNotEmpty) {
        _selectedXFiles = images;
        _displayImages.clear();

        for (var file in images) {
          final bytes = await file.readAsBytes(); // قراءة البيانات كبايتات
          setState(() {
            _displayImages.add(bytes);
          });
        }
      }
    } catch (e) {
      print("Error picking images: $e");
    }
  }

  Future<void> _publish() async {
    if (_selectedXFiles.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("برجاء اختيار صور أولاً")));
      return;
    }

    setState(() => _isLoading = true);
    try {
      // تحويل XFile لـ File (في الموبايل) أو استخدام المسار مباشرة
      // ملاحظة: دالة الرفع عندك تستقبل List<File>
      List<File> filesToUpload = _selectedXFiles.map((x) => File(x.path)).toList();

      // 1. الرفع لـ Cloudinary
      List<String> uploadedUrls = await _imageService.uploadPropertyImages(filesToUpload);

      // 2. الحفظ في Firestore
      await _apiService.publishProperty(
        title: _titleController.text.trim(),
        price: double.parse(_priceController.text.trim()),
        location: _locationController.text.trim(),
        description: _descController.text.trim(),
        imageUrls: uploadedUrls,
      );

      if (mounted) Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("خطأ: $e")));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(title: const Text("إضافة عقار جديد"), backgroundColor: Colors.transparent),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // قسم اختيار الصور (معدل ليستخدم Image.memory)
            _buildImagePickerSection(),
            const SizedBox(height: 20),
            
            _buildField(_titleController, "عنوان الشقة", Icons.apartment),
            _buildField(_priceController, "السعر", Icons.payments, type: TextInputType.number),
            _buildField(_locationController, "الموقع", Icons.pin_drop),
            _buildField(_descController, "الوصف", Icons.notes, lines: 3),
            
            const SizedBox(height: 30),
            _isLoading 
              ? const CircularProgressIndicator(color: AppColors.primary) 
              : SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _publish,
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryNeon),
                    child: const Text("نشر الشقة", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePickerSection() {
    return Column(
      children: [
        GestureDetector(
          onTap: _pickImages,
          child: Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.cardColor,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppColors.primaryNeon.withOpacity(0.3)),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add_photo_alternate, color: AppColors.primary, size: 40),
                Text("اضغط لاختيار الصور", style: TextStyle(color: Colors.white54)),
              ],
            ),
          ),
        ),
        if (_displayImages.isNotEmpty)
          Container(
            height: 110,
            margin: const EdgeInsets.only(top: 15),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _displayImages.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(right: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  // الحل السحري: استخدام Image.memory بدلاً من Image.file
                  child: Image.memory(_displayImages[index], width: 100, height: 100, fit: BoxFit.cover),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildField(TextEditingController controller, String hint, IconData icon, {TextInputType type = TextInputType.text, int lines = 1}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(color: AppColors.cardColor, borderRadius: BorderRadius.circular(12)),
      child: TextField(
        controller: controller,
        keyboardType: type,
        maxLines: lines,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          icon: Icon(icon, color: AppColors.primaryNeon, size: 20),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
          border: InputBorder.none,
        ),
      ),
    );
  }
}