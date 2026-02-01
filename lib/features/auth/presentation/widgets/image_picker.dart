import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class ImagePickerContainer extends StatefulWidget {
  final Function(String path)? onImageSelected;
  final String? initialImage;

  const ImagePickerContainer({
    super.key,
    this.onImageSelected,
    this.initialImage,
  });

  @override
  State<ImagePickerContainer> createState() => _ImagePickerContainerState();
}

class _ImagePickerContainerState extends State<ImagePickerContainer> {
  final ImagePicker _picker = ImagePicker();
  File? _image;

  static const int _maxSizeInMB = 5;

  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 85,
    );

    if (pickedFile == null) return;

    final file = File(pickedFile.path);
    final sizeInMB = file.lengthSync() / (1024 * 1024);

    if (sizeInMB > _maxSizeInMB) {
      _showError('image_size_error'.tr());
      return;
    }

    setState(() {
      _image = file;
    });

    widget.onImageSelected?.call(file.path);
  }

  void _showPickerOptions() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.camera_alt,
                color: AppColors.foundationBlueNormal,
              ),
              title: Text(
                'camera'.tr(),
                style: AppTextStyles.body12Regular,
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.photo_library,
                color: AppColors.foundationBlueNormal,
              ),
              title: Text(
                'gallery'.tr(),
                style: AppTextStyles.body12Regular,
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showPickerOptions,
      child: DottedBorder(
        color: AppColors.foundationBlueNormal,
        strokeWidth: 1,
        dashPattern: const [6, 4],
        borderType: BorderType.RRect,
        radius: Radius.circular(12.r),
        child: Container(
          height: 87.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF4F7F6),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: _image != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.file(
                    _image!,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                )
              : widget.initialImage != null && widget.initialImage!.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Image.network(
                        widget.initialImage!,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.error),
                      ),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.camera_alt_outlined,
                          color: AppColors.foundationBlueNormal,
                          size: 28.sp,
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          'allowed_files'.tr(),
                          style: AppTextStyles.imagePicker,
                        ),
                        Text(
                          'max_size'.tr(),
                          style: AppTextStyles.imagePicker,
                        ),
                      ],
                    ),
        ),
      ),
    );
  }
}
