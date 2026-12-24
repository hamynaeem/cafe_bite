import 'package:flutter/material.dart';

class ProductDetails extends StatefulWidget {
  final String productId;
  final String productName;
  final String productImage;
  final String description;
  final String flavor;
  final double smallPrice;
  final double mediumPrice;
  final double largePrice;

  const ProductDetails({
    Key? key,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.description,
    required this.flavor,
    required this.smallPrice,
    required this.mediumPrice,
    required this.largePrice,
  }) : super(key: key);

  @override
  _ProductDetailsState createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  bool isSmallSelected = false;
  bool isMediumSelected = false;
  bool isLargeSelected = false;
  double selectedPrice = 0;

  @override
  void initState() {
    super.initState();
    // Set default selected price (e.g., small price by default)
    selectedPrice = widget.smallPrice;
    isSmallSelected = true; // Default selection
  }

  void _onSizeChanged(bool? selected, String size) {
    setState(() {
      // Only one size can be selected at a time
      isSmallSelected = size == 'Small' ? selected ?? false : false;
      isMediumSelected = size == 'Medium' ? selected ?? false : false;
      isLargeSelected = size == 'Large' ? selected ?? false : false;

      // Update selected price based on size
      if (isSmallSelected) {
        selectedPrice = widget.smallPrice;
      } else if (isMediumSelected) {
        selectedPrice = widget.mediumPrice;
      } else if (isLargeSelected) {
        selectedPrice = widget.largePrice;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.productName),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image with BoxDecoration
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    widget.productImage,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Product Name
              Text(
                widget.productName,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              // Product Description
              Text(
                widget.description,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 16),

              // Product Flavor
              Text(
                'Flavor: ${widget.flavor}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Size Options
              const Text(
                'Select Size:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              // Checkboxes for small, medium, and large sizes
              CheckboxListTile(
                title: Text('Small - Rs ${widget.smallPrice.toStringAsFixed(2)}'),
                value: isSmallSelected,
                onChanged: (value) {
                  _onSizeChanged(value, 'Small');
                },
              ),
              CheckboxListTile(
                title: Text('Medium - Rs ${widget.mediumPrice.toStringAsFixed(2)}'),
                value: isMediumSelected,
                onChanged: (value) {
                  _onSizeChanged(value, 'Medium');
                },
              ),
              CheckboxListTile(
                title: Text('Large - Rs ${widget.largePrice.toStringAsFixed(2)}'),
                value: isLargeSelected,
                onChanged: (value) {
                  _onSizeChanged(value, 'Large');
                },
              ),

              const SizedBox(height: 16),

              // Display selected price
              Text(
                'Total Price: Rs ${selectedPrice.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 40),

              // Add to Cart Button
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Add functionality to add product to cart
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${widget.productName} (Size: ${isSmallSelected ? "Small" : isMediumSelected ? "Medium" : "Large"}) added to cart!',
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Add to Cart',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
