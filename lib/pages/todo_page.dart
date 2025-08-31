import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/todo_provider.dart';
import '../widgets/todo_item_tile.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController _controller = TextEditingController();
  String _filter = 'all'; // all | active | completed

  @override
  void initState() {
    super.initState();
    // Load existing todos
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TodoProvider>().load();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoProvider>();

    final filtered = todos.items.where((t) {
      switch (_filter) {
        case 'active':
          return !t.completed;
        case 'completed':
          return t.completed;
        default:
          return true;
      }
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todos'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Add a task',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    onSubmitted: (v) async {
                      await context.read<TodoProvider>().add(v);
                      _controller.clear();
                    },
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () async {
                    await context.read<TodoProvider>().add(_controller.text);
                    _controller.clear();
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                FilterChip(
                  selected: _filter == 'all',
                  onSelected: (_) => setState(() => _filter = 'all'),
                  label: const Text('All'),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  selected: _filter == 'active',
                  onSelected: (_) => setState(() => _filter = 'active'),
                  label: Text('Active (${todos.activeCount})'),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  selected: _filter == 'completed',
                  onSelected: (_) => setState(() => _filter = 'completed'),
                  label: Text('Completed (${todos.completedCount})'),
                ),
                const Spacer(),
                TextButton(
                  onPressed: todos.completedCount > 0
                      ? () => context.read<TodoProvider>().clearCompleted()
                      : null,
                  child: const Text('Clear completed'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text('No tasks yet'),
                  )
                : ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return TodoItemTile(
                        id: item.id,
                        title: item.title,
                        completed: item.completed,
                        onChanged: (v) => context.read<TodoProvider>().toggle(item.id),
                        onDelete: () => context.read<TodoProvider>().remove(item.id),
                        onEdit: (newTitle) => context.read<TodoProvider>().updateTitle(item.id, newTitle),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

