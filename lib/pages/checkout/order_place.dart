import 'package:cafe_bite/pages/history/history.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void _placeOrder(
  BuildContext context, 
  String customerName, 
  double totalPrice, 
  String deliveryAddress, 
  String productImage, 
  String productName, 
  String flavor,
) async {
  final orderId = FirebaseFirestore.instance.collection('orders').doc().id;
  final orderData = {
    'orderId': orderId,
    'totalPrice': totalPrice,
    'customerName': customerName,
    'deliveryAddress': deliveryAddress,
    'productImage': productImage,
    'productName': productName,
    'flavor': flavor,
    'createdAt': FieldValue.serverTimestamp(), // Timestamp of when the order is placed
  };

  try {
    // Add the order data to Firestore
    await FirebaseFirestore.instance.collection('orders').doc(orderId).set(orderData);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order placed successfully!')),
    );

    // Navigate to the order history screen after placing the order
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => OrderHistoryScreen()),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to place order: $e')),
    );
  }
}

