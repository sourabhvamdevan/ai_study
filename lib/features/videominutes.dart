import 'package:flutter/material.dart';
import '../services/gemini_service.dart';

class VideoMinutes extends StatefulWidget {
  const VideoMinutes({super.key});

  @override
  State<VideoMinutes> createState() => _VideoMinutesState();
}

class _VideoMinutesState extends State<VideoMinutes> {
  final controller = TextEditingController();
  String notes = "";

  void generate() async {
    notes = await GeminiService.generate(
      "Create short study notes for this video topic:\n${controller.text}",
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Video Minutes")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Enter video topic",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: generate,
              child: const Text("Generate Notes"),
            ),
            Expanded(child: SingleChildScrollView(child: Text(notes))),
          ],
        ),
      ),
    );
  }
}
