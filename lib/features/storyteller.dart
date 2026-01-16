import 'package:flutter/material.dart';
import '../services/gemini_service.dart';

class StoryTeller extends StatefulWidget {
  const StoryTeller({super.key});

  @override
  State<StoryTeller> createState() => _StoryTellerState();
}

class _StoryTellerState extends State<StoryTeller> {
  final controller = TextEditingController();
  String story = "";

  void tell() async {
    story = await GeminiService.generate(
      "Explain this topic as a simple story:\n${controller.text}",
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Story Teller")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Enter topic",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: tell, child: const Text("Tell Story")),
            Expanded(child: SingleChildScrollView(child: Text(story))),
          ],
        ),
      ),
    );
  }
}
