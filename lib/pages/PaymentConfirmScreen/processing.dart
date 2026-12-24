import 'package:flutter/material.dart';

class PaymentProcessingScreen extends StatelessWidget {
  final String paymentMethod;
  final String easypaisaAccount;
  final String jazzCashAccount;
  final String debitCardNumber;
  final String bankAccountNumber;

  PaymentProcessingScreen({
    required this.paymentMethod,
    this.easypaisaAccount = '',
    this.jazzCashAccount = '',
    this.debitCardNumber = '',
    this.bankAccountNumber = '',
  });

  @override
  Widget build(BuildContext context) {
    // Implement your payment processing logic here
    return Scaffold(
      appBar: AppBar(
        title: Text('Processing Payment'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Processing ${paymentMethod} payment...',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20),
            if (paymentMethod == 'Easypaisa') ...[
              Text('Easypaisa Account: $easypaisaAccount'),
            ],
            if (paymentMethod == 'JazzCash') ...[
              Text('JazzCash Account: $jazzCashAccount'),
            ],
            if (paymentMethod == 'Debit Card') ...[
              Text('Debit Card Number: $debitCardNumber'),
            ],
            if (paymentMethod == 'Bank Transfer') ...[
              Text('Bank Account Number: $bankAccountNumber'),
            ],
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Example: Navigate back to previous screen or home screen
                Navigator.pop(context);
              },
              child: Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
