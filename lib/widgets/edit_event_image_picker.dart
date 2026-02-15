import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class EditEventImagePicker extends StatefulWidget {
  final File? pickedImage;
  final Function(File) onImagePicked;

  const EditEventImagePicker({
    super.key,
    required this.pickedImage,
    required this.onImagePicked,
  });

  @override
  State<EditEventImagePicker> createState() =>
      _EditEventImagePickerState();
}

class _EditEventImagePickerState extends State<EditEventImagePicker> {
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? image =
    await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      widget.onImagePicked(File(image.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GestureDetector(
        onTap: pickImage,
        child: Container(
          height: 220,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(16),
          ),
          child: widget.pickedImage != null
              ? ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              widget.pickedImage!,
              fit: BoxFit.cover,
            ),
          )
              : const Center(
            child: Icon(Icons.upload_file, size: 50),
          ),
        ),
      ),
    );
  }
}