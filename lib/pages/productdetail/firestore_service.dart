import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cafe_bite/pages/productdetail/class.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Fetch product details for a specific product
  Future<Product> getProduct(String productId) async {
    try {
      DocumentSnapshot doc = await _db.collection('products').doc(productId).get();

      if (!doc.exists || doc.data() == null) {
        throw Exception('Product not found');
      }

      return Product.fromMap(doc.data() as Map<String, dynamic>, productId);
    } catch (e) {
      throw Exception('Failed to fetch product details: $e');
    }
  }



  // Update user profile
  Future<void> updateUserProfile(String userId, Map<String, dynamic> userData) async {
    try {
      await _db.collection('users').doc(userId).update(userData);
    } catch (e) {
      throw Exception('Failed to update user profile: $e');
    }
  }

  // Get user profile
  Future<Map<String, dynamic>> getUserProfile(String userId) async {
    try {
      DocumentSnapshot doc = await _db.collection('users').doc(userId).get();
      if (!doc.exists || doc.data() == null) {
        throw Exception('User profile not found');
      }
      return doc.data() as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to get user profile: $e');
    }
  }

  // Delete user profile
  Future<void> deleteUserProfile(String userId) async {
    try {
      await _db.collection('users').doc(userId).delete();
    } catch (e) {
      throw Exception('Failed to delete user profile: $e');
    }
  }
}
