import 'package:cloud_firestore/cloud_firestore.dart';

class CartService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addToCart({
    required String productId,
    required String productName,
    required String productImage,
    required String flavor,
    required String description,
    required String selectedSize,
    required double price,
    required int quantity,
  }) async {
    try {
      await _firestore.collection('cart').add({
        'productId': productId,
        'productName': productName,
        'productImage': productImage,
        'flavor': flavor,
        'description': description,
        'selectedSize': selectedSize,
        'price': price,
        'quantity': quantity,
        'totalPrice': price * quantity,
      });
    } catch (e) {
      print('Failed to add to cart: $e');
    }
  }

  Future<void> updateCartItem(String cartItemId, int newQuantity) async {
    try {
      final cartItemDoc = _firestore.collection('cart').doc(cartItemId);
      final cartItem = await cartItemDoc.get();
      final price = cartItem['price'] as double;

      await cartItemDoc.update({
        'quantity': newQuantity,
        'totalPrice': price * newQuantity,
      });
    } catch (e) {
      print('Failed to update cart item: $e');
    }
  }

  Future<void> removeCartItem(String cartItemId) async {
    try {
      await _firestore.collection('cart').doc(cartItemId).delete();
    } catch (e) {
      print('Failed to remove cart item: $e');
    }
  }
}
