import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentConfirmScreen extends StatefulWidget {
  @override
  _PaymentConfirmScreenState createState() => _PaymentConfirmScreenState();
}

class _PaymentConfirmScreenState extends State<PaymentConfirmScreen> {
  String _selectedPaymentMethod = 'Easypaisa';

  final _easypaisaFormKey = GlobalKey<FormState>();
  final TextEditingController _easypaisaNumberController =
      TextEditingController();

  void _submitForm() {
    if (_selectedPaymentMethod == 'Easypaisa' &&
        _easypaisaFormKey.currentState!.validate()) {
      // Process Easypaisa payment
      Get.snackbar('Payment', 'Easypaisa payment processed');
    } else if (_selectedPaymentMethod == 'Cash on Delivery') {
      // Process cash on delivery
      Get.snackbar('Payment', 'Cash on Delivery selected');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payment Confirmation'),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Payment Method:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ListTile(
              title: const Text('Easypaisa'),
              leading: Radio<String>(
                value: 'Easypaisa',
                groupValue: _selectedPaymentMethod,
                onChanged: (String? value) {
                  setState(() {
                    _selectedPaymentMethod = value!;
                  });
                },
              ),
            ),
            ListTile(
              title: const Text('Cash on Delivery'),
              leading: Radio<String>(
                value: 'Cash on Delivery',
                groupValue: _selectedPaymentMethod,
                onChanged: (String? value) {
                  setState(() {
                    _selectedPaymentMethod = value!;
                  });
                },
              ),
            ),
            if (_selectedPaymentMethod == 'Easypaisa')
              Form(
                key: _easypaisaFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFormField(
                      controller: _easypaisaNumberController,
                      decoration: InputDecoration(
                        labelText: 'Easypaisa Number',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        filled: true,
                        fillColor: Colors.grey[200],
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Easypaisa number';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple, // Button background color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  padding:
                      EdgeInsets.symmetric(horizontal: 32.0, vertical: 12.0),
                ),
                child: Text('Confirm Payment', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
