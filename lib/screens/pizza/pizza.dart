import 'package:cafe_bite/screens/pizza/search/search.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cafe_bite/pages/productdetail/details.dart';

class PizzaMenuScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
  IconButton(
    icon: Icon(Icons.search),
    onPressed: () {
       Navigator.push(
         context,
         MaterialPageRoute(builder: (context) => SearchScreen()),
       );
    },
  ),
],
        backgroundColor: Colors.greenAccent,
        title: Text('Pizza Menu'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('products')
            .where('category', isEqualTo: 'Pizza')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Something went wrong'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          final products = snapshot.data?.docs ?? [];

          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.7,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              final data = product.data() as Map<String, dynamic>;

              final ingredients = List<String>.from(data['ingredients'] ?? []);

              return buildProductCard(
                context,
                product.id,
                data['name'],
                data['image_url'],
                data['flavor'],
                data['description'],
                ingredients, // Pass ingredients to the card
              );
            },
          );
        },
      ),
    );
  }

  Widget buildProductCard(
    BuildContext context,
    String productId,
    String name,
    String imageUrl,
    String flavor,
    String description,
    List<String> ingredients,
  ) {
    return GestureDetector(
      onTap: () {
  Navigator.push(
    context,
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => ProductDetailsScreen(
        productId: productId,
        productName: name,
        productImage: imageUrl,
        flavor: flavor,
        description: description,
        ingredients: ingredients, 
      ),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(-1.0, 0.0); // Start from the left
        const end = Offset(0.0, 0.0); // End at the right position (screen center)
        const curve = Curves.easeInOut;

        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);

        return SlideTransition(
          position: offsetAnimation,
          child: child,
        );
      },
    ),
  );
},

      child: Card(
        color: Colors.greenAccent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
          side: BorderSide(color: Colors.grey[300]!, width: 1),
        ),
        elevation: 5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(10.0),
              ),
              child: Image.network(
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
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Flavor: $flavor',
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
  onPressed: () {
    _showIngredientsDialog(context, ingredients);
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.white, // Button background color
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12), // Adjust padding for size
    textStyle: const TextStyle(fontSize: 11, color: Colors.red), // Text size and color
    elevation: 5, // Shadow elevation for box effect
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12), // Rounded corners
    ),
  ),
  child: const Text('Show Ingredients'),
)


                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showIngredientsDialog(BuildContext context, List<String> ingredients) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true, // Allows dismissing the dialog by tapping outside
    barrierLabel: 'Ingredients',
    pageBuilder: (context, animation1, animation2) {
      return Container(); // Required by showGeneralDialog
    },
    transitionBuilder: (context, animation1, animation2, widget) {
      return ScaleTransition(
        scale: CurvedAnimation(
          parent: animation1,
          curve: Curves.easeInOut, // Smooth transition curve
        ),
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20), // Rounded corners
          ),
          backgroundColor: Colors.greenAccent[100], // Background color
          elevation: 10, // Adds shadow
          title: Text(
            'Ingredients',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 20, // Larger title font size for a more professional look
            ),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: ingredients
                  .map(
                    (ingredient) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6.0), // More padding for better spacing
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle_outline, // Adds a small icon next to each ingredient
                            color: Colors.black87,
                            size: 16,
                          ),
                          const SizedBox(width: 8), // Space between icon and text
                          Text(
                            ingredient,
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 16, // Increased font size for readability
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10), // Padding for the button
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8), // Rounded button corners
                ),
                backgroundColor: Colors.redAccent.withOpacity(0.1), // Slight background color for the button
              ),
              child: Text(
                'Close',
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      );
    },
    transitionDuration: const Duration(milliseconds: 300), // Animation duration
  );
}


}
