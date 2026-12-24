import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../cart/carts_creen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final String productId;
  final String productName;
  final String productImage;
  final String flavor;
  final String description;
  final List<String> ingredients;

  ProductDetailsScreen({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.flavor,
    required this.description,
    required this.ingredients,
  });

  @override
  _ProductDetailsScreenState createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  Map<String, bool> selectedSizes = {
    'Small': false,
    'Medium': false,
    'Large': false,
  };

  double smallPrice = 0;
  double mediumPrice = 0;
  double largePrice = 0;

  @override
  void initState() {
    super.initState();
    fetchPrices();
  }

  Future<void> fetchPrices() async {
    try {
      DocumentSnapshot productDoc = await FirebaseFirestore.instance
          .collection('products')
          .doc(widget.productId)
          .get();

      final data = productDoc.data() as Map<String, dynamic>;

      setState(() {
        smallPrice = data['smallPrice']?.toDouble() ?? 0;
        mediumPrice = data['mediumPrice']?.toDouble() ?? 0;
        largePrice = data['largePrice']?.toDouble() ?? 0;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to fetch prices: $e')),
      );
    }
  }

  Future<void> addToCart() async {
    final selectedSize = selectedSizes.entries
        .firstWhere((entry) => entry.value, orElse: () => MapEntry('', false))
        .key;

    if (selectedSize.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please select a size.')),
      );
      return;
    }

    double selectedPrice;
    switch (selectedSize) {
      case 'Small':
        selectedPrice = smallPrice;
        break;
      case 'Medium':
        selectedPrice = mediumPrice;
        break;
      case 'Large':
        selectedPrice = largePrice;
        break;
      default:
        selectedPrice = 0.0;
    }

    try {
      await FirebaseFirestore.instance.collection('cart').add({
        'productId': widget.productId,
        'productName': widget.productName,
        'productImage': widget.productImage,
        'flavor': widget.flavor,
        'description': widget.description,
        'selectedSize': selectedSize,
        'price': selectedPrice,
        'quantity': 1,
        'totalPrice': selectedPrice,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Added to cart successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add to cart: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.productName),
        backgroundColor: Colors.greenAccent,
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
             Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CartScreen()),
        );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  widget.productImage,
                  fit: BoxFit.cover,
                  height: 200,
                  width: double.infinity,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              widget.productName,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.greenAccent,
              ),
            ),
            SizedBox(height: 10),
            Text('Flavor: ${widget.flavor}', style: TextStyle(fontSize: 18)),
            Divider(),
            SizedBox(height: 20),
            Text('Description:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text(widget.description, style: TextStyle(fontSize: 16)),
            SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: widget.ingredients
                  .map((ingredient) => Padding(
                        padding: const EdgeInsets.only(bottom: 4.0),
                        child: Text(ingredient),
                      ))
                  .toList(),
            ),
            SizedBox(height: 20),
            Divider(),
            SizedBox(height: 10),
            Text(
              'Select Size:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: selectedSizes.keys.map((size) {
                final price = (size == 'Small')
                    ? smallPrice
                    : (size == 'Medium')
                        ? mediumPrice
                        : largePrice;

                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.greenAccent, width: 1),
                    borderRadius: BorderRadius.circular(5),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  margin: const EdgeInsets.only(bottom: 8.0),
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: selectedSizes[size],
                        onChanged: (bool? value) {
                          setState(() {
                            selectedSizes.keys.forEach((key) {
                              selectedSizes[key] = false;
                            });
                            selectedSizes[size] = value ?? false;
                          });
                        },
                      ),
                      Text(size, style: TextStyle(fontSize: 16)),
                      Spacer(),
                      Text('Rs ${price.toStringAsFixed(2)}', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 20),
            Container(
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [Colors.greenAccent, Colors.green],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(9),
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        offset: Offset(0, 4),
        blurRadius: 10,
      ),
    ],
  ),
  child: ElevatedButton(
    onPressed: () {
      if (selectedSizes.containsValue(true)) {
        addToCart();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Please select a size.')),
        );
      }
    },
    child: Text(
      'Add to Cart',
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.white, backgroundColor: Colors.transparent, padding: EdgeInsets.symmetric(vertical: 17, horizontal: 25),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
      ), // Text color
      elevation: 0, // Remove default elevation to apply custom shadow
    ),
  ),
)

          ],
        ),
      ),
    );
  }
}
