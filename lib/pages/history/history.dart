import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OrderHistoryScreen extends StatefulWidget {
  @override
  _OrderHistoryScreenState createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order History'),
      ),
      body: FutureBuilder<QuerySnapshot>(
        future: _firestore.collection('orders').get(), // Fetch all orders
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error fetching orders: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text('No orders found.'));
          }

          final orders = snapshot.data!.docs;
          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index].data() as Map<String, dynamic>;
              return _buildOrderCard(order);
            },
          );
        },
      ),
    );
  }

  Widget _buildOrderCard(Map<String, dynamic> order) {
    return Card(
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Display product image if available
            if (order['productImage'] != null)
              Image.network(
                order['productImage'],
                height: 100,
                fit: BoxFit.cover,
              ),
            SizedBox(height: 10),

            // Display product name
            Text(
              'Product: ${order['productName'] ?? 'N/A'}', // Handle null
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 5),

            // Display flavor name
            Text(
              'Flavor: ${order['flavor'] ?? 'N/A'}', // Handle null
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 5),

            // Display the order date
            Text(
              'Order Date: ${_formatDate(order['createdAt'])}',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(Timestamp? timestamp) {
    if (timestamp == null) return 'N/A'; // Check for null timestamp
    DateTime date = timestamp.toDate();
    // Use DateFormat from the intl package for better date formatting
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }
  
  DateFormat(String s) {}
}
