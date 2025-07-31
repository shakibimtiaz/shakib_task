import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

class SubmissionViewPage extends StatelessWidget {
  final Map<String, dynamic> data;
  const SubmissionViewPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Submission View')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: data.entries.map((e) => ListTile(
          title: Text(e.key),
          subtitle: Text(e.value.toString()),
        )).toList(),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () async {
            final dir = await getApplicationDocumentsDirectory();
            final file = File('${dir.path}/form_submission.txt');
            await file.writeAsString(data.toString());
            Get.snackbar('Saved', 'Submission saved to local storage');
          },
          child: const Text('Save'),
        ),
      ),
    );
  }
}