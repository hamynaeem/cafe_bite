class Product {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String flavor;
  final double? priceSmall;
  final double? priceMedium;
  final double? priceLarge;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.flavor,
    this.priceSmall,
    this.priceMedium,
    this.priceLarge,
  });

  // Factory constructor to create a Product instance from Firestore data
  factory Product.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Product(
      id: documentId,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      flavor: data['flavor'] ?? '',
      priceSmall: (data['priceSmall'] as num?)?.toDouble(),
      priceMedium: (data['priceMedium'] as num?)?.toDouble(),
      priceLarge: (data['priceLarge'] as num?)?.toDouble(),
    );
  }

  // Method to convert Product instance to a Map for Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'flavor': flavor,
      'priceSmall': priceSmall,
      'priceMedium': priceMedium,
      'priceLarge': priceLarge,
    };
  }

  // Method to convert a map into a Product instance
  static Future<Product> fromMap(Map<String, dynamic> data, String productId) async {
    return Product(
      id: productId,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      flavor: data['flavor'] ?? '',
      priceSmall: (data['priceSmall'] as num?)?.toDouble(),
      priceMedium: (data['priceMedium'] as num?)?.toDouble(),
      priceLarge: (data['priceLarge'] as num?)?.toDouble(),
    );
  }
}
