import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatefulWidget {
  @override
  _OtpScreenState createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  String? _verificationId;

  // Function to send OTP
  Future<void> _sendOtp() async {
    String phoneNumber = _phoneNumberController.text.trim();

    // Make sure the phone number is valid
    if (phoneNumber.isNotEmpty) {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) {
          // Auto-retrieve or instant verification
          _signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          // Handle verification failure
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(e.message ?? 'Verification failed'),
          ));
        },
        codeSent: (String verificationId, int? resendToken) {
          // Save the verification ID so it can be used to verify the OTP later
          setState(() {
            _verificationId = verificationId;
          });
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          setState(() {
            _verificationId = verificationId;
          });
        },
      );
    }
  }

  // Function to verify the OTP
  Future<void> _verifyOtp() async {
    String otp = _otpController.text.trim();

    if (_verificationId != null && otp.isNotEmpty) {
      // Create a PhoneAuthCredential with the OTP
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: otp,
      );

      // Sign in the user
      await _signInWithCredential(credential);
    }
  }

  // Function to sign in with the PhoneAuthCredential
  Future<void> _signInWithCredential(PhoneAuthCredential credential) async {
    try {
      // Sign the user in with the credential
      UserCredential userCredential = await _auth.signInWithCredential(credential);

      // If successful, you can navigate to another screen
      if (userCredential.user != null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Phone number verified successfully!'),
        ));
        // Navigate to home screen or another page
      }
    } catch (e) {
      // Handle the error
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Verification failed: $e'),
      ));
    }
  }

  // UI for phone number and OTP fields
  Widget _buildPhoneNumberField() {
    return TextField(
      controller: _phoneNumberController,
      decoration: InputDecoration(
        labelText: 'Phone Number',
        prefixIcon: Icon(Icons.phone),
        border: OutlineInputBorder(),
      ),
      keyboardType: TextInputType.phone,
    );
  }

  Widget _buildOtpField() {
    return TextField(
      controller: _otpController,
      decoration: InputDecoration(
        labelText: 'OTP',
        prefixIcon: Icon(Icons.lock),
        border: OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Phone Authentication')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildPhoneNumberField(),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _sendOtp,
              child: Text('Send OTP'),
            ),
            SizedBox(height: 16),
            _buildOtpField(),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _verifyOtp,
              child: Text('Verify OTP'),
            ),
          ],
        ),
      ),
    );
  }
}
