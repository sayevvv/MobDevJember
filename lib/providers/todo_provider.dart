import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/todo.dart';

class TodoProvider extends ChangeNotifier {
  static const _storageKey = 'todos_v1';

  final List<Todo> _items = [];

  List<Todo> get items => List.unmodifiable(_items);
  int get activeCount => _items.where((t) => !t.completed).length;
  int get completedCount => _items.where((t) => t.completed).length;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonStr = prefs.getString(_storageKey);
      if (jsonStr == null) return;
      final List data = json.decode(jsonStr) as List;
      _items
        ..clear()
        ..addAll(data.map((e) => Todo.fromJson(e as Map<String, dynamic>)));
      notifyListeners();
    } catch (_) {
      // Ignore storage errors (e.g., in tests or unsupported platforms)
    }
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = json.encode(_items.map((e) => e.toJson()).toList());
      await prefs.setString(_storageKey, data);
    } catch (_) {
      // Ignore storage errors
    }
  }

  Future<void> add(String title) async {
    if (title.trim().isEmpty) return;
    _items.insert(
      0,
      Todo(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title.trim(),
      ),
    );
    await _save();
    notifyListeners();
  }

  Future<void> toggle(String id) async {
    final idx = _items.indexWhere((t) => t.id == id);
    if (idx == -1) return;
    final t = _items[idx];
    _items[idx] = t.copyWith(completed: !t.completed);
    await _save();
    notifyListeners();
  }

  Future<void> updateTitle(String id, String newTitle) async {
    final idx = _items.indexWhere((t) => t.id == id);
    if (idx == -1) return;
    _items[idx] = _items[idx].copyWith(title: newTitle.trim());
    await _save();
    notifyListeners();
  }

  Future<void> remove(String id) async {
    _items.removeWhere((t) => t.id == id);
    await _save();
    notifyListeners();
  }

  Future<void> clearCompleted() async {
    _items.removeWhere((t) => t.completed);
    await _save();
    notifyListeners();
  }
}
