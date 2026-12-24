import 'dart:async';
import 'package:flutter/material.dart';

class OrderCountdownScreen extends StatefulWidget {
  final String category; // Pass the category (Pizza, Burger, etc.) when placing an order

  OrderCountdownScreen({required this.category});

  @override
  _OrderCountdownScreenState createState() => _OrderCountdownScreenState();
}

class _OrderCountdownScreenState extends State<OrderCountdownScreen> {
  late Duration _remainingTime; // Remaining time for the order
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Initialize the countdown time based on the product category
    _setOrderTime();
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel(); // Stop the timer when the widget is disposed
    super.dispose();
  }

  // Function to set countdown time based on category
  void _setOrderTime() {
    switch (widget.category) {
      case 'Pizza':
        _remainingTime = Duration(minutes: 45);
        break;
      case 'Burger':
        _remainingTime = Duration(minutes: 30);
        break;
      case 'Sandwich':
        _remainingTime = Duration(minutes: 15);
        break;
      case 'Rice':
        _remainingTime = Duration(minutes: 10);
        break;
      default:
        _remainingTime = Duration(minutes: 10); // Default time
    }
  }

  // Function to start the countdown timer
  void _startCountdown() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingTime.inSeconds > 0) {
        setState(() {
          _remainingTime = _remainingTime - Duration(seconds: 1);
        });
      } else {
        _timer?.cancel(); // Stop the timer when time is up
        _showOrderReadyDialog();
      }
    });
  }

  // Function to display a dialog when the order is ready
  void _showOrderReadyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Order Ready'),
        content: Text('Your ${widget.category} is ready for pickup!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  // Function to format the time for display
  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    String seconds = twoDigits(duration.inSeconds.remainder(60));
    return "${twoDigits(duration.inHours)}:$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order Countdown'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Order for ${widget.category}',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              _formatDuration(_remainingTime),
              style: TextStyle(fontSize: 48, color: Colors.red),
            ),
            SizedBox(height: 20),
            Text(
              'Remaining Time',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
