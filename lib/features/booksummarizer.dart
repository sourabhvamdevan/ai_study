import 'package:flutter/material.dart';
import '../services/gemini_service.dart';
import '../services/hive_service.dart';

class BookSummarizer extends StatefulWidget {
  const BookSummarizer({super.key});

  @override
  State<BookSummarizer> createState() => _BookSummarizerState();
}

class _BookSummarizerState extends State<BookSummarizer> {
  final controller = TextEditingController();
  String result = "";
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Book Summarizer")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText: "Paste your study text",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: summarize,
              child: const Text("Summarize"),
            ),
            const SizedBox(height: 12),
            if (loading) const CircularProgressIndicator(),
            Expanded(child: SingleChildScrollView(child: Text(result))),
          ],
        ),
      ),
    );
  }

  void summarize() async {
    setState(() => loading = true);

    result = await GeminiService.generate(
      "Summarize this for exam preparation:\n${controller.text}",
    );

    HiveService.save("summary", result);

    setState(() => loading = false);
  }
}
