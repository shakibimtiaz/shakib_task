import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/models/form_model.dart';
import '../controller/form_page_controller.dart';

class FormPage extends StatelessWidget {
  final FormModel form;
  const FormPage({super.key, required this.form});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FormPageController(form));

    return Scaffold(
      appBar: AppBar(title: Text(form.formName)),
      body: Form(
        key: controller.formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: controller.buildFormFields(),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: controller.submit,
          child: const Text('Submit'),
        ),
      ),
    );
  }
}
