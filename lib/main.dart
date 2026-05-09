import 'package:flutter/material.dart';

void main() {
  runApp(const BushiApp());
}

class BushiApp extends StatelessWidget {
  const BushiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bushi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bushi')),
      body: const Center(
        child: Text('Martial-arts technique, step by step.'),
      ),
    );
  }
}
