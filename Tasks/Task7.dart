import 'package:flutter/material.dart';
import 'dart:convert'; // Step 2: Import for json.decode()

void main() {
  runApp(const JsonListApp());
}

class JsonListApp extends StatelessWidget {
  const JsonListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: JsonListScreen(),
    );
  }
}

class JsonListScreen extends StatelessWidget {
  const JsonListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Step 1: Define a JSON string
    const String jsonString = '[{"name":"Apple"}, {"name":"Banana"}, {"name":"Cherry"}, {"name":"Mango"}]';

    // Step 2: Decode the JSON string into a Dart list
    final List<dynamic> fruitList = json.decode(jsonString);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fruits List from JSON'),
      ),
      // Step 3: Display data using ListView.builder
      body: ListView.builder(
        itemCount: fruitList.length,
        itemBuilder: (context, index) {
          final fruit = fruitList[index];
          return ListTile(
            leading: const Icon(Icons.food_bank, color: Colors.green),
            title: Text(fruit['name']),
          );
        },
      ),
    );
  }
}
