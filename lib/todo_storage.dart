import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'todo.dart';

class TodoStorage {
  static const String key = "todo_list";

  Future<void> saveTodos(List<Todo> todos) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> todoList = todos
        .map((todo) => jsonEncode(todo.toJson()))
        .toList();

    await prefs.setStringList(key, todoList);
  }

  Future<List<Todo>> loadTodos() async {
    final prefs = await SharedPreferences.getInstance();

    List<String>? todoList = prefs.getStringList(key);

    if (todoList == null) return [];

    return todoList.map((item) => Todo.fromJson(jsonDecode(item))).toList();
  }
}
