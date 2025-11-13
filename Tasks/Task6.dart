import 'package:flutter/material.dart';

void main() {
  runApp(const ListViewApp());
}

class ListViewApp extends StatelessWidget {
  const ListViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ItemListScreen(),
    );
  }
}

class ItemListScreen extends StatelessWidget {
  const ItemListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List of Items'),
      ),
      // Step 1: Use ListView.builder as the body
      body: ListView.builder(
        itemCount: 10, // Step 2: Define itemCount
        itemBuilder: (context, index) {
          // Step 3: Return a ListTile for each item
          return ListTile(
            leading: const Icon(Icons.list),
            title: Text('Item ${index + 1}'), // Step 4: Display item title
            subtitle: const Text('This is a description of the item.'),
            onTap: () {
              print('Tapped on Item ${index + 1}');
            },
          );
        },
      ),
    );
  }
}
