import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:team4_group_project/viewmodels/create_event_viewmodel.dart';

class CreateEventView extends StatefulWidget {
  final String title;
  const CreateEventView({super.key, required this.title});

  @override
  State<CreateEventView> createState() => _CreateEventViewState();
}

class _CreateEventViewState extends State<CreateEventView> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CreateEventViewModel>();
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 4,
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: vm.isSaving
                  ? null
                  : () async {
                      // capture input and UI handlers before any await to avoid using
                      // BuildContext across async gaps.
                      final data = {
                        'title': _titleController.text.trim(),
                        'description': _descController.text.trim(),
                      };
                      final navigator = Navigator.of(context);
                      final messenger = ScaffoldMessenger.of(context);

                      final success = await vm.saveEvent(data);
                      if (!mounted) return;
                      if (success) {
                        navigator.pop();
                      } else {
                        messenger.showSnackBar(
                          SnackBar(
                            content: Text('Error saving event: ${vm.error}'),
                          ),
                        );
                      }
                    },
              child: vm.isSaving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
