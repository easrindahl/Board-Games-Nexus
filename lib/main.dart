import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:team4_group_project/views/test_view.dart';

import 'package:team4_group_project/models/test_model.dart';


void main() {
  runApp(
    ChangeNotifierProvider(

      create: (context) => test_model(),
      child: const MyApp(),

    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter Demo",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const test_view(title: "test 1"),
    );
  }
}
