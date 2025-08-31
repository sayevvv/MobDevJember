import 'package:flutter/material.dart';

class TodoItemTile extends StatefulWidget {
  final String id;
  final String title;
  final bool completed;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onDelete;
  final ValueChanged<String> onEdit;

  const TodoItemTile({
    super.key,
    required this.id,
    required this.title,
    required this.completed,
    required this.onChanged,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  State<TodoItemTile> createState() => _TodoItemTileState();
}

class _TodoItemTileState extends State<TodoItemTile> {
  Future<void> _showEditDialog() async {
    final controller = TextEditingController(text: widget.title);
    final result = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit task'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(hintText: 'Task title'),
            onSubmitted: (v) => Navigator.pop(context, v.trim()),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
    if (result != null && result.isNotEmpty && result != widget.title) {
      widget.onEdit(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.completed
        ? const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey)
        : const TextStyle();

    return Dismissible(
      key: ValueKey(widget.id),
      background: Container(
        color: Colors.red.shade400,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      secondaryBackground: Container(
        color: Colors.red.shade400,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => widget.onDelete(),
      child: ListTile(
        leading: Checkbox(
          value: widget.completed,
          onChanged: widget.onChanged,
        ),
        title: Text(widget.title, style: style),
        onTap: () => widget.onChanged(!widget.completed),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Edit',
              onPressed: _showEditDialog,
              icon: const Icon(Icons.edit),
            ),
            IconButton(
              tooltip: 'Delete',
              onPressed: widget.onDelete,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }
}

