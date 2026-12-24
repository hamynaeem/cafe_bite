import 'package:flutter/material.dart';
import 'product_detail/details.dart';

class Expense extends StatefulWidget {
  @override
  State<Expense> createState() => _ExpenseState();
}

class _ExpenseState extends State<Expense> {
  double _minPrice = 50; // Min price in PKR (Rs)
  double _maxPrice = 1000; // Max price in PKR (Rs)
  String _searchQuery = ''; // Search query for item name
  String _selectedCategory = 'Burger'; // Default selected category

  final List<String> categories = ['Burger', 'Pizza', 'Sandwich', 'Biryani']; // Categories list

  // Static list of products (mock data)
  final List<Map<String, dynamic>> products = [
    {
      'id': '1',
      'name': 'Cheeseburger',
      'image_url': 'assets/images/burger1.png',
      'price': 150.0,
      'category': 'Sandwich'
    },
  {
      'id': '1',
      'name': 'Cheeseburger',
      'image_url': 'assets/images/burger1.png',
      'price': 150.0,
      'category': 'Burger'
    },  {
      'id': '1',
      'name': 'Cheeseburger',
      'image_url': 'assets/images/burger1.png',
      'price': 150.0,
      'category': 'Burger'
    },  {
      'id': '1',
      'name': 'Cheeseburger',
      'image_url': 'assets/images/burger1.png',
      'price': 150.0,
      'category': 'Burger'
    },  {
      'id': '1',
      'name': 'Cheeseburger',
      'image_url': 'assets/images/burger1.png',
      'price': 150.0,
      'category': 'Burger'
    },  {
      'id': '1',
      'name': 'rice',
      'image_url': 'assets/images/burger1.png',
      'price': 150.0,
      'category': 'BurgSandwicher'
    },    {
      'id': '5',
      'name': 'Pepperoni Pizza',
      'image_url': 'assets/images/pizza.png',
      'price': 400.0,
      'category': 'Pizza'
    },
    {
      'id': '5',
      'name': 'Pepperoni Pizza',
      'image_url': 'assets/images/pizza.png',
      'price': 600.0,
      'category': 'Pizza'
    },
    {
      'id': '5',
      'name': 'Pepperoni Pizza',
      'image_url': 'assets/images/pizza.png',
      'price': 555.0,
      'category': 'Pizza'
    },
    // ...
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'), // Generalized Title for Menu
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Dropdown for selecting category
            DropdownButton<String>(
              value: _selectedCategory,
              items: categories.map((category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value ?? 'Burger'; // Update selected category
                });
              },
            ),
            const SizedBox(height: 16),

            // Search Bar
            TextField(
              decoration: const InputDecoration(
                labelText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value; // Update search query
                });
              },
            ),
            const SizedBox(height: 16),

            // Price Range Slider
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Price Range (PKR)",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                RangeSlider(
                  values: RangeValues(_minPrice, _maxPrice),
                  min: 50,
                  max: 2000, // Adjusting maximum value
                  divisions: 50,
                  labels: RangeLabels(
                    "Rs ${_minPrice.toStringAsFixed(0)}",
                    "Rs ${_maxPrice.toStringAsFixed(0)}",
                  ),
                  onChanged: (RangeValues values) {
                    setState(() {
                      _minPrice = values.start;
                      _maxPrice = values.end;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Display filtered items based on category, price, and search filter
            Expanded(
              child: _getFilteredProducts().isNotEmpty
                  ? GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.7,
                      ),
                      itemCount: _getFilteredProducts().length,
                      itemBuilder: (context, index) {
                        final product = _getFilteredProducts()[index];

                        return buildProductCard(
                          context,
                          product['id'], // Pass productId
                          product['name'],
                          product['image_url'],
                          product['price'].toString(), // Pass price
                        );
                      },
                    )
                  : const Center(child: Text('No products found')), // Message for no results
            ),
          ],
        ),
      ),
    );
  }

  // Function to filter products based on category, price, and search query
  List<Map<String, dynamic>> _getFilteredProducts() {
    return products.where((product) {
      final price = product['price'] as double;
      final name = product['name'] as String;

      // Check if price is within the range and if name contains the search query
      return product['category'] == _selectedCategory &&
          price >= _minPrice &&
          price <= _maxPrice &&
          name.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  // Function to create product card with image, name, and price
  Widget buildProductCard(
    BuildContext context,
    String productId,
    String name,
    String imageUrl,
    String price, // Added price parameter
  ) {
    return GestureDetector(
      onTap: () {
        // Navigate to ProductDetailsScreen when tapped
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetails(
              productId: productId,
              productName: name,
              productImage: imageUrl,
              description: 'Product details go here',
              flavor: '',
              smallPrice: 100.0, // Example price for small
              mediumPrice: 150.0, // Example price for medium
              largePrice: 200.0, // Example price for large
            ),
          ),
        );
      },
      child: Card(
        color: Colors.greenAccent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        elevation: 5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10.0),
              ),
              child: Image.asset(
                imageUrl,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rs $price', // Display price
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
