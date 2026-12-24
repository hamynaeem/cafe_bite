import 'package:cafe_bite/pages/Notification/notication.dart';
import 'package:cafe_bite/pages/productdetail/details.dart';
import 'package:cafe_bite/screens/pizza/pizza.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../screens/burger/burger.dart';
import '../../screens/rice/rice.dart';
import '../../screens/sandwich/sandwich.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _universityName;

  @override
  void initState() {
    super.initState();
    _fetchUniversityName();
  }

  Future<void> _fetchUniversityName() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      setState(() {
        _universityName = userDoc['university'];
      });
    }
  }

  final List<String> sliderImages = [
    'assets/images/pizzza.png',
    'assets/images/baryani.png',
    'assets/images/burger.png',
    'assets/images/pizzza.png',
    'assets/images/pizzza.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(Icons.notification_add),
            onPressed: () {
              // Navigate to NotificationScreen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotificationScreen()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // Navigate to SearchableScreen
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (context) => SearchableScreen()),
              // );
            },
          ),
        ],

        title: Text(_universityName ??
            'Home'), // Display the university name or default to 'Home'
        backgroundColor: const Color.fromARGB(255, 105, 240, 217),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.png', // Background image path
              fit: BoxFit.cover,
            ),
          ),
          ListView(
            padding: EdgeInsets.all(16.0),
            children: [
              SizedBox(height: 20),
              Divider(),
              Text(
                'Menu',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 20),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.85,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  buildCategoryCard(
                      context, 'Burger', 'assets/images/burger.png', 'Burger'),
                  buildCategoryCard(
                      context, 'Pizza', 'assets/images/pizzza.png', 'Pizza'),
                  buildCategoryCard(context, 'Sandwich',
                      'assets/images/sandwich.png', 'Sandwich'),
                  buildCategoryCard(context, 'Baryni',
                      'assets/images/baryani.png', 'Biryani'),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildCategoryCard(
      BuildContext context, String title, String imagePath, String category) {
    return GestureDetector(
      onTap: () {
        Widget categoryScreen;
        switch (category) {
          case 'Pizza':
            categoryScreen = PizzaMenuScreen();
            break;
          case 'Burger':
            categoryScreen = BurgerMenuScreen();
            break;
          case 'Sandwich':
            categoryScreen = SandwichMenuScreen();
            break;
          case 'Biryani':
            categoryScreen = BiryaniMenuScreen();
            break;
          default:
            categoryScreen = PizzaMenuScreen(); // Default screen
        }
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => categoryScreen),
        );
      },
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        elevation: 6,
        shadowColor: Colors.black.withOpacity(0.2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(20.0),
              ),
              child: Image.asset(
                imagePath,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryScreen extends StatelessWidget {
  final String category;

  CategoryScreen({required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category),
        backgroundColor: Colors.greenAccent,
        foregroundColor: Colors.black,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('products')
            .where('category', isEqualTo: category)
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
              childAspectRatio: 1,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              final data = product.data() as Map<String, dynamic>;

              return buildProductCard(
                context,
                data['name'] ?? '',
                data['image_url'] ?? '',
                data['flavor'] ?? '',
              );
            },
          );
        },
      ),
    );
  }

  Widget buildProductCard(
      BuildContext context, String name, String imageUrl, String flavor) {
    return GestureDetector(
      onTap: () async {
        try {
          DocumentSnapshot snapshot = await FirebaseFirestore.instance
              .collection('products')
              .doc(name)
              .get();

          if (snapshot.exists) {
            final data = snapshot.data() as Map<String, dynamic>;
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetailsScreen(
                  productName: name,
                  description: data['description'] ?? '',
                  productImage: imageUrl,
                  flavor: flavor,
                  productId: snapshot.id,
                  ingredients: List<String>.from(data['ingredients'] ?? []),
                ),
              ),
            );
          } else {
            // Handle the case when product does not exist
            print('Product not found');
          }
        } catch (e) {
          print('Error fetching description: $e');
        }
      },
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        elevation: 6,
        shadowColor: Colors.black.withOpacity(0.2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(20.0),
              ),
              child: Image.network(
                imageUrl,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Flavor: $flavor',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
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
