import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../form_page/view/form_page.dart';
import '../controller/form_list_controller.dart';

class FormListPage extends StatelessWidget {
  const FormListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FormListController());

    return Scaffold(
      appBar: AppBar(title: const Text('Available Forms')),
      body: Obx(() {
        return ListView.builder(
          itemCount: controller.forms.length,
          itemBuilder: (context, index) {
            final form = controller.forms[index];
            return ListTile(
              title: Text(form.formName),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Get.to(() => FormPage(form: form)),
            );
          },
        );
      }),
    );
  }
}