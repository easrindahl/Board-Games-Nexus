import 'package:flutter/material.dart';

class CreateEventView extends StatefulWidget {
  final String title;
  const CreateEventView({super.key, required this.title});

  @override
  State<CreateEventView> createState() => _CreateEventViewState();
}

class _CreateEventViewState extends State<CreateEventView> {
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
