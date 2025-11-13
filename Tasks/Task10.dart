import 'package:flutter/material.dart';

void main() {
  runApp(const DraggableDemoApp());
}

class DraggableDemoApp extends StatelessWidget {
  const DraggableDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DraggableExample(),
    );
  }
}

class DraggableExample extends StatefulWidget {
  const DraggableExample({super.key});

  @override
  State<DraggableExample> createState() => _DraggableExampleState();
}

class _DraggableExampleState extends State<DraggableExample> {
  Color _targetColor = Colors.grey; // initial color of the DragTarget
  String _targetText = "Drop Here"; // text for DragTarget

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Draggable & DragTarget Demo'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Step 1: Create a Draggable widget
            Draggable<Color>(
              data: Colors.blue, // Data passed to DragTarget
              child: Container(
                width: 100,
                height: 100,
                color: Colors.blue,
                child: const Center(
                  child: Text(
                    'Drag me',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              // Step 2: Feedback (appears when dragging)
              feedback: Opacity(
                opacity: 0.7,
                child: Container(
                  width: 100,
                  height: 100,
                  color: Colors.blue,
                  child: const Center(
                    child: Text(
                      'Drag me',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              childWhenDragging: Container(
                width: 100,
                height: 100,
                color: Colors.grey[300],
                child: const Center(
                  child: Text('Dragging...'),
                ),
              ),
            ),
            const SizedBox(height: 50),
            // Step 3: Create a DragTarget
            DragTarget<Color>(
              onAccept: (color) {
                // Step 4: When item is dropped, update state
                setState(() {
                  _targetColor = color;
                  _targetText = "Dropped!";
                });
              },
              builder: (context, candidateData, rejectedData) {
                return Container(
                  width: 150,
                  height: 150,
                  color: _targetColor,
                  child: Center(
                    child: Text(
                      _targetText,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
