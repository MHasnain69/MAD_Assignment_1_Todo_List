import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../lib/todo_storage.dart';
import '../lib/todo.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Todo Storage Tests', () {
    test('Save todos to SharedPreferences', () async {
      SharedPreferences.setMockInitialValues({});

      final storage = TodoStorage();

      List<Todo> todos = [
        Todo(title: "Study Flutter"),
        Todo(title: "Go to Gym"),
      ];

      await storage.saveTodos(todos);

      final prefs = await SharedPreferences.getInstance();
      final storedList = prefs.getStringList("todo_list");

      expect(storedList!.length, 2);
    });
  });

  test('Load todos from SharedPreferences', () async {
    SharedPreferences.setMockInitialValues({
      "todo_list": ['{"title":"Test Todo","isDone":false}'],
    });

    final storage = TodoStorage();

    List<Todo> todos = await storage.loadTodos();

    expect(todos.length, 1);
    expect(todos[0].title, "Test Todo");
    expect(todos[0].isDone, false);
  });
}
