import 'package:hive/hive.dart';

class HiveService {
  static final box = Hive.box('studyBox');

  static void save(String type, String content) {
    box.add({
      "type": type,
      "content": content,
      "time": DateTime.now().toString(),
    });
  }

  static List getAll() {
    return box.values.toList();
  }
}
