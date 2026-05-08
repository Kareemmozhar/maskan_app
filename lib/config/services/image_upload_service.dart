import 'dart:io';

import 'package:cloudinary_public/cloudinary_public.dart';

class ImageUploadService {
  final cloudinary = CloudinaryPublic('dv5ookrap', 'Maskan_img ', cache: false);

  Future<List<String>> uploadPropertyImages(List<File> images) async {
    List<String> imageUrls = [];
    try {
      for (var image in images) {
        CloudinaryResponse response = await cloudinary.uploadFile(
          CloudinaryFile.fromFile(image.path, folder: 'maskan_properties'),
        );
        imageUrls.add(response.secureUrl);
      }
    } catch (e) {
      print("Error uploading images: $e");
    }
    return imageUrls;
  }
}