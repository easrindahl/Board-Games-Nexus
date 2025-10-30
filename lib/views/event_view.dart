import 'package:flutter/material.dart';

class EventView extends StatefulWidget {
  final String title;
  const EventView({super.key, required this.title});

  @override
  State<EventView> createState() => _EventViewState();
}

class _EventViewState extends State<EventView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Text('Event content goes here'),
      ),
    );
  }
}
