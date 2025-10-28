import 'package:flutter/material.dart';
import 'package:team4_group_project/views/create_event_view.dart';

/// Thin wrapper that preserves the public `CreateEventPage` symbol
/// while moving UI into `lib/views/create_event_view.dart`.
class CreateEventPage extends StatelessWidget {
  const CreateEventPage({super.key});

  @override
  Widget build(BuildContext context) => const CreateEventView();
}
