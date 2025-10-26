import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:team4_group_project/views/test_view_route.dart';
import 'package:team4_group_project/views/test_view_1.dart';
import 'package:team4_group_project/views/test_view_2.dart';

import 'package:team4_group_project/models/test_model_1.dart';
import 'package:team4_group_project/models/test_model_2.dart';
import 'package:team4_group_project/models/test_model_3.dart';


void main() {
   runApp(

    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => test_provider_1()),
        ChangeNotifierProvider(create: (context) => test_provider_2()),
      ],
      child: const MyApp(),
    ),
  ); 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'home',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => const test_view_route(),
        '/test_view_1': (context) => const test_view_1(title: 'test view 1'),
        '/test_view_2': (context) => const test_view_2(title: 'test view 2'),
      },
    );
  }
} 