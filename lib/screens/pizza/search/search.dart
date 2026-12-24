import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text('Search Pizza by Flavor'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value.toLowerCase(); // Update the search query
                });
              },
              decoration: InputDecoration(
                labelText: 'Enter flavor name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('products')
                  .where('category', isEqualTo: 'Pizza')
                  .where('flavorSearch', isGreaterThanOrEqualTo: searchQuery) // Filter by flavor
                  .where('flavorSearch', isLessThanOrEqualTo: searchQuery + '\uf8ff') // Add upper bound for matching
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Something went wrong'));
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                final products = snapshot.data?.docs ?? [];

                if (products.isEmpty) {
                  return Center(child: Text('No products found'));
                }

                return ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    final data = product.data() as Map<String, dynamic>;

                    return ListTile(
                      leading: Image.network(data['image_url'], width: 50, height: 50, fit: BoxFit.cover),
                      title: Text(data['name']),
                      subtitle: Text('Flavor: ${data['flavor']}'),
                      onTap: () {
                        // Navigate to product details screen (implement this if needed)
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
