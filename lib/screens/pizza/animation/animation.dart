import 'package:flutter/material.dart';

class AnimatedElevatedButton extends StatefulWidget {
  final List<String> ingredients;

  const AnimatedElevatedButton({Key? key, required this.ingredients}) : super(key: key);

  @override
  _AnimatedElevatedButtonState createState() => _AnimatedElevatedButtonState();
}

class _AnimatedElevatedButtonState extends State<AnimatedElevatedButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() {
          _isPressed = true;
        });
      },
      onTapUp: (_) {
        setState(() {
          _isPressed = false;
        });
        _showIngredientsDialog(context, widget.ingredients);
      },
      onTapCancel: () {
        setState(() {
          _isPressed = false;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200), // Smooth animation duration
        curve: Curves.easeInOut, // Smooth transition curve
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: _isPressed ? Colors.red[100] : Colors.white, // Change color when pressed
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              offset: _isPressed ? Offset(2, 2) : Offset(4, 4), // Elevation change on press
              blurRadius: _isPressed ? 3 : 8, // Smooth shadow effect
            ),
          ],
        ),
        child: Text(
          'Show Ingredients',
          style: TextStyle(
            color: _isPressed ? Colors.red[900] : Colors.red, // Text color transition
            fontSize: 11,
          ),
        ),
      ),
    );
  }

  void _showIngredientsDialog(BuildContext context, List<String> ingredients) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Ingredients'),
          content: SingleChildScrollView(
            child: ListBody(
              children: ingredients
                  .map((ingredient) => Text(ingredient))
                  .toList(),
            ),
          ),
          actions: [
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
