import 'package:cafe_bite/pages/Expense%20managing/expence.dart';
import 'package:cafe_bite/pages/PaymentConfirmScreen/payment_Confirm_Screen.dart';
import 'package:cafe_bite/pages/history/history.dart';
import 'package:cafe_bite/pages/login/login.dart';
import 'package:cafe_bite/pages/productdetail/tracking.dart';
import 'package:cafe_bite/pages/profile/edit_profile.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../helpcenter/help_center.dart';


class Profile extends StatefulWidget {
  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final User? user = FirebaseAuth.instance.currentUser;
  String firstName = '';
  String lastName = '';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    if (user != null) {
      _loadUserData();
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _loadUserData() async {
    try {
      DocumentSnapshot userData = await FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .get();

      if (userData.exists) {
        setState(() {
          firstName = userData['first_name'] ?? '';
          lastName = userData['last_name'] ?? '';
        });
      } else {
        Get.snackbar('Error', 'User data not found');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load user data');
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      Get.offAll(LoginPage()); // Navigate to LoginPage after logout
    } catch (e) {
      Get.snackbar('Error', 'Failed to log out: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildProfileHeader(),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.all(16),
                    children: [
                      _buildProfileListCard(
                        title: 'Payment Confirm',
                        icon: Icons.payment,
                        onTap: () => Get.to(() => PaymentConfirmScreen()),
                      ),
                      _buildProfileListCard(
                        title: 'Help Center',
                        icon: Icons.help,
                        onTap: () => Get.to(() => HelpCenterScreen()),
                      ),
                      _buildProfileListCard(
                        title: 'Order Tracking',
                        icon: Icons.track_changes,
                        onTap: () => Get.to(() => OrderCountdownScreen(category: '',)), 
                      ),
                      _buildProfileListCard(
                        title: 'Expense Management',
                        icon: Icons.money_off,
                        onTap: () => Get.to(() => Expense()),
                      ),
                      _buildProfileListCard(
                        title: 'Edit Profile',
                        icon: Icons.edit,
                        onTap: () => Get.to(() => EditProfileScreen()),
                      ),
                       _buildProfileListCard(
                        title: 'HIstory',
                        icon: Icons.history_edu,
                        onTap: () => Get.to(() => OrderHistoryScreen()),
                      ),
                      _buildProfileListCard(
                        title: 'Logout',
                        icon: Icons.logout,
                        onTap: _logout,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      color: Colors.greenAccent[100],
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(
            Icons.account_circle,
            size: 64,
            color: Colors.greenAccent,
          ),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user != null ? '$firstName $lastName' : 'Guest User',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Email: ${user?.email ?? 'N/A'}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileListCard({required String title, required IconData icon, required VoidCallback onTap}) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.white, Colors.grey[200]!],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 32,
                  color: Colors.greenAccent,
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.deepPurple,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

