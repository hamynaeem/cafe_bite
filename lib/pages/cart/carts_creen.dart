import 'package:cafe_bite/pages/checkout/check_out.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CartScreen extends StatefulWidget {
  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double subtotal = 0.0;

  @override
  void initState() {
    super.initState();
    calculateSubtotal();
  }

  void calculateSubtotal() async {
    final snapshot = await FirebaseFirestore.instance.collection('cart').get();
    double total = 0.0;
    for (var doc in snapshot.docs) {
      final item = doc.data();
      final price = (item['price'] as num?)?.toDouble() ?? 0.0;
      final quantity = (item['quantity'] as num?)?.toInt() ?? 0;
      total += price * quantity;
    }
    setState(() {
      subtotal = total;
    });
  }

  void updateQuantity(DocumentSnapshot doc, bool increase) async {
    final currentQuantity = (doc['quantity'] as num?)?.toInt() ?? 0;
    final newQuantity = increase ? currentQuantity + 1 : currentQuantity - 1;

    if (newQuantity > 0) {
      await FirebaseFirestore.instance.collection('cart').doc(doc.id).update({'quantity': newQuantity});
    } else {
      await FirebaseFirestore.instance.collection('cart').doc(doc.id).delete();
    }

    // Recalculate subtotal after the update
    calculateSubtotal();
  }

  void deleteItem(DocumentSnapshot doc) async {
    await FirebaseFirestore.instance.collection('cart').doc(doc.id).delete();

    // Recalculate subtotal after the item is deleted
    calculateSubtotal();
  }

  void placeOrderAndClearCart() async {
    final cartSnapshot = await FirebaseFirestore.instance.collection('cart').get();
    
    // Assuming you have a collection called 'orders' to store the placed order
    final orderData = {
      'items': cartSnapshot.docs.map((doc) => doc.data()).toList(),
      'subtotal': subtotal,
      'timestamp': FieldValue.serverTimestamp(),
    };

    // Add the order to the 'orders' collection
    await FirebaseFirestore.instance.collection('orders').add(orderData);

    // Clear the cart after the order is placed
    for (var doc in cartSnapshot.docs) {
      await FirebaseFirestore.instance.collection('cart').doc(doc.id).delete();
    }

    // Recalculate subtotal after clearing the cart
    calculateSubtotal();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cart'),
        backgroundColor: Colors.greenAccent,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('cart').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('An error occurred: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text('Your cart is empty.'));
          }

          final cartItems = snapshot.data!.docs;

          // Convert Firestore documents to CartItem instances
          final cartItemList = cartItems.map((doc) {
            final item = doc.data() as Map<String, dynamic>;
            return CartItem(
              productImage: item['productImage'] ?? '',
              productName: item['productName'] ?? 'Unknown Product',
              productSize: item['selectedSize'] ?? 'N/A',
              productFlavor: item['flavor'] ?? 'No Flavor',
              productPrice: (item['price'] as num?)?.toDouble() ?? 0.0,
              quantity: (item['quantity'] as num?)?.toInt() ?? 0,
            );
          }).toList();

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final doc = cartItems[index];
                    final item = doc.data() as Map<String, dynamic>;

                    final productName = item['productName'] ?? 'Unknown Product';
                    final selectedSize = item['selectedSize'] ?? 'N/A';
                    final flavor = item['flavor'] ?? 'No Flavor'; // Added flavor
                    final price = (item['price'] as num?)?.toDouble() ?? 0.0;
                    final quantity = (item['quantity'] as num?)?.toInt() ?? 0;
                    final totalPrice = price * quantity;
                    final productImageUrl = item['productImage'] ?? '';

                    return Dismissible(
                      key: Key(doc.id),
                      direction: DismissDirection.endToStart,
                      onDismissed: (direction) => deleteItem(doc),
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Icon(Icons.delete, color: Colors.white),
                      ),
                      child: Card(
                        margin: const EdgeInsets.all(8.0),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(8.0),
                          leading: productImageUrl.isNotEmpty
                              ? Image.network(productImageUrl)
                              : SizedBox(
                                  width: 50,
                                  height: 50,
                                  child: Icon(Icons.image, color: Colors.grey),
                                ),
                          title: Text(productName),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Size: $selectedSize\nFlavor: $flavor\nPrice: Rs ${price.toStringAsFixed(1)}'), // Added flavor display
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () => updateQuantity(doc, false),
                                    icon: Icon(Icons.remove_circle_outline),
                                  ),
                                  Text('$quantity'),
                                  IconButton(
                                    onPressed: () => updateQuantity(doc, true),
                                    icon: Icon(Icons.add_circle_outline),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: Text('Total: Rs ${totalPrice.toStringAsFixed(1)}'),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total:', style: TextStyle(fontSize: 18)),
                          Text('Rs ${subtotal.toStringAsFixed(1)}',
                              style: TextStyle(fontSize: 18)),
                        ],
                      ),
                      SizedBox(height: 8.0), // Space between total and button
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CheckoutScreen(
                                totalAmount: subtotal,
                                cartItems: cartItemList, // Pass the list of cart items
                              ),
                            ),
                          ).then((value) {
                            // Once the checkout process is done, clear the cart
                            placeOrderAndClearCart();
                          });
                        },
                        child: Text('Proceed to Checkout', style: TextStyle(color: Colors.black),),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 22), backgroundColor: Colors.greenAccent,
                          minimumSize: Size(double.infinity, 40), // Full-width button
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
