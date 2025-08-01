class FormModel {
  final String formName;
  final int id;
  final List<SectionModel> sections;

  FormModel({required this.formName, required this.id, required this.sections});

  factory FormModel.fromJson(Map<String, dynamic> json) {
    return FormModel(
      formName: json['formName'],
      id: json['id'],
      sections: (json['sections'] as List).map((s) => SectionModel.fromJson(s)).toList(),
    );
  }
}

class SectionModel {
  final String name;
  final String key;
  final List<FieldModel> fields;

  SectionModel({required this.name, required this.key, required this.fields});

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(
      name: json['name'],
      key: json['key'],
      fields: (json['fields'] as List).map((f) => FieldModel.fromJson(f)).toList(),
    );
  }
}

class FieldModel {
  final int id;
  final String key;
  final FieldProperties properties;

  FieldModel({required this.id, required this.key, required this.properties});

  factory FieldModel.fromJson(Map<String, dynamic> json) {
    return FieldModel(
      id: json['id'],
      key: json['key'],
      properties: FieldProperties.fromJson(json['properties']),
    );
  }
}

class FieldProperties {
  final String type;
  final String defaultValue;
  final String? hintText;
  final String label;
  final int? minLength;
  final int? maxLength;
  final bool? multiImage; // ✅ Added

  FieldProperties({
    required this.type,
    required this.defaultValue,
    this.hintText,
    required this.label,
    this.minLength,
    this.maxLength,
    this.multiImage,
  });

  factory FieldProperties.fromJson(Map<String, dynamic> json) {
    return FieldProperties(
      type: json['type'],
      defaultValue: json['defaultValue'],
      hintText: json['hintText'],
      label: json['label'],
      minLength: json['minLength'],
      maxLength: json['maxLength'],
      multiImage: json['multiImage'],
    );
  }
}

