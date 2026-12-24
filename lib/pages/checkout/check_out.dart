import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CheckoutScreen extends StatefulWidget {
  final List<CartItem> cartItems;
  final double totalAmount;

  CheckoutScreen({required this.cartItems, required this.totalAmount});

  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController _departmentController = TextEditingController();
  final TextEditingController _roomController = TextEditingController();
  final TextEditingController _rollNoController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _easypaisaController = TextEditingController();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _isEditing = false;
  String _selectedPaymentMethod = 'Cash on Delivery';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadAddress();
  }

  Future<void> _loadAddress() async {
    setState(() {
      _isLoading = true;
    });
    try {
      DocumentSnapshot addressDoc = await _firestore.collection('addresses').doc('user-address').get();
      if (addressDoc.exists) {
        Map<String, dynamic>? data = addressDoc.data() as Map<String, dynamic>?;
        if (data != null) {
          setState(() {
            _departmentController.text = data['department'] ?? '';
            _roomController.text = data['room no'] ?? '';
            _rollNoController.text = data['roll no'] ?? '';
            _phoneController.text = data['phone no'] ?? '';
          });
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load address: $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _saveAddress() async {
    if (_departmentController.text.isEmpty ||
        _roomController.text.isEmpty ||
        _rollNoController.text.isEmpty ||
        _phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill all address fields.')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });
    try {
      await _firestore.collection('addresses').doc('user-address').set({
        'department': _departmentController.text,
        'room no': _roomController.text,
        'roll no': _rollNoController.text,
        'phone no': _phoneController.text,
      });
      setState(() {
        _isEditing = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Address saved successfully!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save address: $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _placeOrder() async {
    if (_selectedPaymentMethod.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please select a payment method.')),
      );
      return;
    }

    if (_selectedPaymentMethod == 'Easypaisa' && _easypaisaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter your Easypaisa account number.')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });
    try {
      String userId = 'user-id'; // Replace with actual user ID

      await _firestore.collection('orders').add({
        'userId': userId,
        'cartItems': widget.cartItems.map((item) => item.toMap()).toList(),
        'totalAmount': widget.totalAmount,
        'address': {
          'department': _departmentController.text,
          'room no': _roomController.text,
          'roll no': _rollNoController.text,
          'phone no': _phoneController.text,
        },
        'paymentMethod': _selectedPaymentMethod,
        'easypaisaNumber': _selectedPaymentMethod == 'Easypaisa'
            ? _easypaisaController.text
            : null,
        'status': 'Pending',
        'timestamp': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Order placed successfully!')),
      );

      Navigator.pop(context); // Navigate back to the previous screen
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to place order: $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text('Checkout', style: TextStyle(color: Colors.white),),
      ),
      body: SafeArea(
        child: _isLoading
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildOrderSummary(),
                    SizedBox(height: 20),
                    _buildAddressSection(),
                    SizedBox(height: 20),
                    _buildPaymentMethodSection(),
                    SizedBox(height: 20),
                    _buildPlaceOrderButton(screenWidth),
                  ],
                ),
              ),
      ),
    );
  }

 Widget _buildOrderSummary() {
  return Container(
    padding: const EdgeInsets.all(19),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(6),
      boxShadow: [
        BoxShadow(
          color: Colors.greenAccent,
          spreadRadius: 12,
          blurRadius: 10,
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Order Summary',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Container(
          height: min(widget.cartItems.length * 100.0, 300.0), // Adjust height based on content
          child: ListView.builder(
            itemCount: widget.cartItems.length,
            itemBuilder: (context, index) {
              CartItem item = widget.cartItems[index];
              return Container(
                margin: EdgeInsets.symmetric(vertical: 8.0),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Product Image
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.network(
                        item.productImage,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Product Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            item.productName,
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Flavor: ${item.productFlavor}',
                            style: TextStyle(fontSize: 14),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Size: ${item.productSize}',
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    // Product Price and Quantity
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${item.productPrice.toStringAsFixed(2)} Rs x ${item.quantity}',
                            style: TextStyle(fontSize: 14),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Total: ${(item.productPrice * item.quantity).toStringAsFixed(2)} Rs',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Total Amount: ${widget.totalAmount.toStringAsFixed(2)} Rs',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}


  Widget _buildAddressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Class Address:',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        _isEditing ? _buildAddressForm() : _buildAddressDisplay(),
      ],
    );
  }

  Widget _buildAddressForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(_departmentController, 'Department'),
        SizedBox(height: 10),
        _buildTextField(_roomController, 'Room No'),
        SizedBox(height: 10),
        _buildTextField(_rollNoController, 'Roll No'),
        SizedBox(height: 10),
        _buildTextField(_phoneController, 'Phone No'),
        SizedBox(height: 20),
        _buildSaveButton(),
      ],
    );
  }

  Widget _buildAddressDisplay() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.greenAccent,
            spreadRadius: 2,
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Department: ${_departmentController.text}'),
          SizedBox(height: 10),
          Text('Room No: ${_roomController.text}'),
          SizedBox(height: 10),
          Text('Roll No: ${_rollNoController.text}'),
          SizedBox(height: 10),
          Text('Phone No: ${_phoneController.text}'),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _isEditing = true;
              });
            },
            child: Text('Edit Address'),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _saveAddress,
        child: Text('Save Address'),
      ),
    );
  }

  Widget _buildPaymentMethodSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment Method:',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        RadioListTile<String>(
          title: Text('Cash on Delivery'),
          value: 'Cash on Delivery',
          groupValue: _selectedPaymentMethod,
          onChanged: (value) {
            setState(() {
              _selectedPaymentMethod = value!;
            });
          },
        ),
        RadioListTile<String>(
          title: Text('Easypaisa'),
          value: 'Easypaisa',
          groupValue: _selectedPaymentMethod,
          onChanged: (value) {
            setState(() {
              _selectedPaymentMethod = value!;
            });
          },
        ),
        if (_selectedPaymentMethod == 'Easypaisa') ...[
          SizedBox(height: 10),
          _buildTextField(_easypaisaController, 'Easypaisa Account Number'),
        ],
      ],
    );
  }

  Widget _buildPlaceOrderButton(double screenWidth) {
  return SizedBox(
    width: screenWidth,
    child: ElevatedButton(
      onPressed: _placeOrder,
      child: Text(
        'Place Order',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black, // Text color
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent, // Transparent background
        padding: EdgeInsets.symmetric(vertical: 16.0),
        side: BorderSide(
          color: Colors.greenAccent, // Border color
          width: 2.0, // Border width
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0), // Rounded corners
        ),
        elevation: 0, // No shadow
      ),
    ),
  );
}

}

class CartItem {
  final String productImage;
  final String productName;
  final String productFlavor;
  final String productSize;
  final double productPrice;
  final int quantity;

  CartItem({
    required this.productImage,
    required this.productName,
    required this.productFlavor,
    required this.productSize,
    required this.productPrice,
    required this.quantity,
  });

  Map<String, dynamic> toMap() {
    return {
      'productImage': productImage,
      'productName': productName,
      'productFlavor': productFlavor,
      'productSize': productSize,
      'productPrice': productPrice,
      'quantity': quantity,
    };
  }
}
