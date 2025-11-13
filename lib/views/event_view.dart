import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:team4_group_project/viewmodels/event_viewModel.dart';
import 'package:team4_group_project/models/user_service.dart' show getCurrentUserId;

// simple dialog that displays details for a single event
class EventViewDialog extends StatefulWidget {
  final Map<String, dynamic> event;

  const EventViewDialog({super.key, required this.event});

  @override
  State<EventViewDialog> createState() => _EventViewDialogState();
}

class _EventViewDialogState extends State<EventViewDialog> {
  late Set<String> _attendees;
  bool _isProcessing = false;
  String? _error;
  String? _currentUserId;

  @override
  void initState() {
    super.initState();
    final raw = widget.event['attendees'] as List<dynamic>?;
    _attendees = raw != null
        ? raw.map((e) => e?.toString() ?? '').where((s) => s.isNotEmpty).toSet()
        : <String>{};
    // load current user id for button label/logic
    getCurrentUserId().then((id) {
      if (mounted) setState(() => _currentUserId = id);
    });
  }

  Future<void> _toggleRsvp() async {
    final eventId = widget.event['__docID'] as String? ?? widget.event['EventId'] as String? ?? '';
    if (eventId.isEmpty) return;
    setState(() {
      _isProcessing = true;
      _error = null;
    });
    try {
      final vm = context.read<EventViewModel>();
      final currentUserId = _currentUserId ?? await getCurrentUserId();
      if (currentUserId.isEmpty) {
        setState(() => _error = 'Not signed in');
        return;
      }
      final success = await vm.rsvpToEvent(eventId);
      if (success) {
        setState(() {
          if (_attendees.contains(currentUserId)) {
            _attendees.remove(currentUserId);
          } else {
            _attendees.add(currentUserId);
          }
        });
      } else {
        setState(() => _error = vm.error ?? 'Failed to update RSVP');
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final event = widget.event;
    final title = event['Title'] as String? ?? 'Untitled Event';
    final description = event['Description'] as String? ?? '';
    final location = event['EventLocation'] as String? ?? '';
    final date = event['EventDate'] as String? ?? '';
    final timeStr = event['timeStr'] as String? ?? '';

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                    tooltip: 'Close',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (date.isNotEmpty || timeStr.isNotEmpty)
                Row(
                  children: [
                    if (date.isNotEmpty) Text(date),
                    if (date.isNotEmpty && timeStr.isNotEmpty)
                      const SizedBox(width: 8),
                    if (timeStr.isNotEmpty) Text(timeStr),
                  ],
                ),
              if (location.isNotEmpty) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16),
                    const SizedBox(width: 4),
                    Expanded(child: Text(location)),
                  ],
                ),
              ],
              if (description.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(_error!, style: const TextStyle(color: Colors.red)),
              ],
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Close'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: _isProcessing ? null : _toggleRsvp,
                    child: _isProcessing
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text((_currentUserId != null && _attendees.contains(_currentUserId))
                            ? 'Cancel RSVP'
                            : 'RSVP'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
