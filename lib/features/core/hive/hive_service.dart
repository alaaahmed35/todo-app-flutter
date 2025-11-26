import 'package:hive/hive.dart';

class HiveService {
  static const String boxName = 'todos_box';

  static Future<void> init() async {
    await Hive.openBox<String>(boxName);
  }

  static Box<String> get box => Hive.box<String>(boxName);

  static void saveTodos(List<String> todos) {
    box.put('todos', todos.join('|||'));
  }

  static List<String> getTodos() {
    final data = box.get('todos', defaultValue: '');
    if (data!.isEmpty) return [];
    return data.split('|||');
  }
}