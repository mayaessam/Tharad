import 'dart:io';

class ImageValidator {
  static const int maxSizeMB = 5;

  static void validate(File file) {
    final sizeMB = file.lengthSync() / (1024 * 1024);
    if (sizeMB > maxSizeMB) {
      throw Exception('حجم الصورة يجب ألا يزيد عن 5MB');
    }
  }
}
