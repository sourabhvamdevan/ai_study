import 'package:flutter/material.dart';
import '../services/gemini_service.dart';

class StudyCard extends StatefulWidget {
  const StudyCard({super.key});

  @override
  State<StudyCard> createState() => _StudyCardState();
}

class _StudyCardState extends State<StudyCard> {
  String question = "Tap generate";
  String answer = "";
  bool showAnswer = false;

  void generate() async {
    final data = await GeminiService.generate(
      "Create one flashcard on Machine Learning in Q&A format",
    );

    setState(() {
      question = data.split("\n")[0];
      answer = data;
      showAnswer = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Study Cards")),
      body: Center(
        child: InkWell(
          onTap: () => setState(() => showAnswer = !showAnswer),
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(showAnswer ? answer : question),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: generate,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
