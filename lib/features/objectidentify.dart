import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/gemini_service.dart';
import '../services/hive_service.dart';

class ObjectIdentify extends StatefulWidget {
  const ObjectIdentify({super.key});

  @override
  State<ObjectIdentify> createState() => _ObjectIdentifyState();
}

class _ObjectIdentifyState extends State<ObjectIdentify> {
  File? image;
  String result = "";
  bool loading = false;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    setState(() {
      image = File(picked.path);
      loading = true;
      result = "";
    });

    final response = await GeminiService.identifyObject(image!);

    HiveService.save("object", response);

    setState(() {
      result = response;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Object Identify")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: pickImage,
              icon: const Icon(Icons.image),
              label: const Text("Pick Image"),
            ),
            const SizedBox(height: 12),

            if (image != null) Image.file(image!, height: 200),

            const SizedBox(height: 12),

            if (loading) const CircularProgressIndicator(),

            Expanded(
              child: SingleChildScrollView(
                child: Text(result, style: const TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
