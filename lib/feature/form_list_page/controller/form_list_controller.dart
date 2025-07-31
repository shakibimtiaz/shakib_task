import 'package:get/get.dart';
import 'package:shakib_task/core/models/form_loader.dart';
import '../../../core/models/form_model.dart';

class FormListController extends GetxController {
  var forms = <FormModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadForms();
  }

  void loadForms() {
    forms.value = FormLoader.loadAllForms();
  }
}