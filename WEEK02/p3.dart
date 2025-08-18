import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter UI Widgets',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter UI Design'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0), // Adds padding around entire body
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.only(bottom: 20), // Space below container
                padding: EdgeInsets.all(12),           // Padding inside container
                color: Colors.lightBlue[100],          // Background color
                child: Text(
                  'Hello, Flutter!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900],
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  // Button pressed action (empty for now)
                },
                child: Text('Click Me'),
                style: ElevatedButton.styleFrom(
                  primary: Colors.blueAccent,           // Button color
                  padding: EdgeInsets.symmetric(
                      horizontal: 30, vertical: 15),    // Button padding
                  textStyle: TextStyle(fontSize: 18),
                ),
              ),
              SizedBox(height: 30),  // Adds vertical space between widgets
              Container(
                padding: EdgeInsets.all(20),
                color: Colors.amber[100],
                child: Text(
                  'This is a container with padding and margin.',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
