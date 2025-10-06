import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Page')),
      body: Center(
        child: GestureDetector(
          onHorizontalDragEnd: (details) {
            Navigator.pop(context);
          },
          child: Container(
            padding: EdgeInsets.all(20),
            color: Colors.green,
            child: Text(
              'Swipe horizontally to go back',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}
