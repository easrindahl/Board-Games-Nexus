import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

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
      title: 'Home Page',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => const test_view_1(),
        '/test_view_2': (context) => const test_view_2(title: 'test view 2 (1)'),
        '/test_view_3': (context) => const test_view_3(title: 'test view 3 (2)'),
      },
    );
  }
} 