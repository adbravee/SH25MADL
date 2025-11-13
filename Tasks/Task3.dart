import 'package:flutter/material.dart';

void main() {
  runApp(const RowButtonsApp());
}

class RowButtonsApp extends StatelessWidget {
  const RowButtonsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Action Buttons Row',
      home: Scaffold(
        appBar: AppBar(title: const Text('Action Buttons')),
        body: const Center(
          child: ActionButtonsRow(),
        ),
      ),
    );
  }
}

class ActionButtonsRow extends StatelessWidget {
  const ActionButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly, // evenly spaced
      children: [
        IconButton(
          icon: const Icon(Icons.call, color: Colors.green),
          onPressed: () => print('Call pressed'),
        ),
        IconButton(
          icon: const Icon(Icons.message, color: Colors.blue),
          onPressed: () => print('Message pressed'),
        ),
        IconButton(
          icon: const Icon(Icons.email, color: Colors.red),
          onPressed: () => print('Email pressed'),
        ),
      ],
    );
  }
}
