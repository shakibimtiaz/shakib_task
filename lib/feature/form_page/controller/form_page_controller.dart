import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/models/form_model.dart';
import '../../submission/view/submission_view_page.dart';

class FormPageController extends GetxController {
  final FormModel form;
  final formKey = GlobalKey<FormState>();
  final RxMap<String, dynamic> formData = <String, dynamic>{}.obs;
  final ImagePicker _picker = ImagePicker();

  FormPageController(this.form);

  Future<void> pickImage(String key, {bool multiImage = false}) async {
    if (multiImage) {
      final List<XFile> files = await _picker.pickMultiImage();
      if (files.isNotEmpty) {
        formData[key] = files.map((file) => File(file.path)).toList();
        update();
      }
    } else {
      final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
      if (picked != null) {
        formData[key] = File(picked.path);
        update();
      }
    }
  }

  List<Widget> buildFormFields() {
    List<Widget> widgets = [];

    for (final section in form.sections) {
      widgets.add(Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(section.name, style: const TextStyle(fontWeight: FontWeight.bold)),
      ));

      for (final field in section.fields) {
        if (field.properties.type == 'imageView') {
          widgets.add(_buildImagePicker(field));
        } else {
          widgets.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: field.properties.label,
                  hintText: field.properties.hintText,
                ),
                validator: (value) {
                  if ((field.properties.minLength != null && (value?.length ?? 0) < field.properties.minLength!) ||
                      (field.properties.maxLength != null && (value?.length ?? 0) > field.properties.maxLength!)) {
                    return 'Invalid length';
                  }
                  return null;
                },
                onSaved: (value) => formData[field.key] = value,
              ),
            ),
          );
        }
      }
    }

    return widgets;
  }

  Widget _buildImagePicker(FieldModel field) {
    return GetBuilder<FormPageController>(builder: (_) {
      final dynamic selectedImage = formData[field.key];

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(field.properties.label, style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => pickImage(field.key, multiImage: field.properties.multiImage ?? false),
            child: Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Theme.of(Get.context!).textTheme.bodyLarge!.color ?? Colors.grey),
                image: selectedImage is File
                    ? DecorationImage(image: FileImage(selectedImage), fit: BoxFit.cover)
                    : null,
              ),
              alignment: Alignment.center,
              child: selectedImage == null
                  ? const Icon(Icons.add_a_photo, size: 40, color: Colors.grey)
                  : null,
            ),
          ),

          // Multi-image preview
          if (selectedImage is List<File>)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: selectedImage.map<Widget>((file) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(file, height: 80, width: 80, fit: BoxFit.cover),
                );
              }).toList(),
            ),
        ],
      );
    });
  }

  void submit() {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      Get.to(() => SubmissionViewPage(data: formData));
    }
  }
}
