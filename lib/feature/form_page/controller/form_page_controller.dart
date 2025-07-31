import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/models/form_model.dart';
import '../../submission/view/submission_view_page.dart';

class FormPageController extends GetxController {
  final FormModel form;
  final formKey = GlobalKey<FormState>();
  final RxMap<String, dynamic> formData = <String, dynamic>{}.obs;

  FormPageController(this.form);

  List<Widget> buildFormFields() {
    List<Widget> widgets = [];

    for (final section in form.sections) {
      widgets.add(Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(section.name, style: const TextStyle(fontWeight: FontWeight.bold)),
      ));

      for (final field in section.fields) {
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

    return widgets;
  }

  void submit() {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      Get.to(() => SubmissionViewPage(data: formData));
    }
  }
}