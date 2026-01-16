import 'package:flutter/material.dart';
import 'features/booksummarizer.dart';
import 'features/studycard.dart';
import 'features/videominutes.dart';
import 'features/storyteller.dart';
import 'features/objectidentify.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Study Assistant")),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: [
          _tile(context, "Book Summary", const BookSummarizer()),
          _tile(context, "Study Cards", const StudyCard()),
          _tile(context, "Video Minutes", const VideoMinutes()),
          _tile(context, "Story Teller", const StoryTeller()),
          _tile(context, "Object Identify", const ObjectIdentify()),
        ],
      ),
    );
  }

  Widget _tile(BuildContext context, String title, Widget page) {
    return InkWell(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Card(
        elevation: 4,
        child: Center(child: Text(title, textAlign: TextAlign.center)),
      ),
    );
  }
}
