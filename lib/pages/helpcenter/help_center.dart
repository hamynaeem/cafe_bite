import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpCenterScreen extends StatefulWidget {
  @override
  _HelpCenterScreenState createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  final DocumentReference _customerSupportDoc =
      FirebaseFirestore.instance.collection('customerSupport').doc('supportInfo');

  List<Map<String, String>> faqs = [];
  Map<String, String> customerSupport = {
    'phone': '+923103389782', // Default phone number
    'whatsapp': '+923103389782', // Default WhatsApp number
  };

  final _feedbackController = TextEditingController();
  bool _feedbackSubmitted = false;
  bool _feedbackEmpty = false;

  @override
  void initState() {
    super.initState();
    _fetchFaqs();
    _fetchCustomerSupport();
  }

  void _fetchFaqs() {
    setState(() {
      faqs = [
        {
          'question': 'How do I create an account?',
          'answer':
              'To create an account, go to the signup page and fill out the registration form with your details.'
        },
        {
          'question': 'How can I order a pizza?',
          'answer':
              'Select a pizza from the menu, choose your size and toppings, then add it to your cart and proceed to checkout.'
        },
        {
          'question': 'How do I edit my profile?',
          'answer':
              'Go to the profile section and click on "Edit Profile" to update your information.'
        },
        {
          'question': 'What payment methods are available?',
          'answer':
              'We accept various payment methods including credit/debit cards and cash on delivery.'
        },
        {
          'question': 'How can I track my order?',
          'answer':
              'Go to the "Orders" section in the app to view the status and tracking details of your current order.'
        },
      ];
    });
  }

  void _fetchCustomerSupport() async {
    DocumentSnapshot docSnapshot = await _customerSupportDoc.get();
    if (docSnapshot.exists) {
      setState(() {
        customerSupport['phone'] = docSnapshot['phone'] ?? '+923103389782';
        customerSupport['whatsapp'] = docSnapshot['whatsapp'] ?? '+923103389782';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Help Center'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFaqsSection(),
            Divider(thickness: 2),
            _buildCustomerSupportSection(),
            Divider(thickness: 2),
            _buildFeedbackSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildFaqsSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'FAQs',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              if (faqs.isEmpty)
                Center(child: CircularProgressIndicator())
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: faqs.length,
                  itemBuilder: (context, index) {
                    var faq = faqs[index];
                    return ExpansionTile(
                      title: Text(faq['question'] ?? 'No question'),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(faq['answer'] ?? 'No answer'),
                        ),
                      ],
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomerSupportSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Customer Support',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('Phone: ${customerSupport['phone'] ?? '+923103389782'}'),
              SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {
                  _launchPhone(customerSupport['phone'] ?? '+923103389782');
                },
                child: Text('Call', style: TextStyle(color: Colors.greenAccent)),
              ),
              SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {
                  _launchWhatsApp(
                      customerSupport['whatsapp']!, 'Hello, I need assistance with my order.');
                },
                child: Text('WhatsApp', style: TextStyle(color: Colors.greenAccent)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeedbackSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Feedback',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              if (_feedbackSubmitted)
                Center(child: Text('Thank you for your feedback!', style: TextStyle(color: Colors.green)))
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('We value your feedback. Please let us know how we can improve.'),
                    SizedBox(height: 8),
                    TextField(
                      controller: _feedbackController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Enter your feedback here...',
                        errorText: _feedbackEmpty ? 'Please enter your feedback' : null,
                      ),
                      maxLines: 4,
                    ),
                    SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _feedbackEmpty = _feedbackController.text.trim().isEmpty;
                          if (!_feedbackEmpty) {
                            _feedbackSubmitted = true;
                            // Handle the feedback submission, e.g., send to server
                            print('Feedback: ${_feedbackController.text}');
                            _feedbackController.clear();
                          }
                        });
                      },
                      child: Text('Submit Feedback'),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _launchPhone(String phone) async {
    final String formattedPhone = phone.replaceAll(RegExp(r'[^0-9+]'), '');

    final Uri phoneLaunchUri = Uri(
      scheme: 'tel',
      path: formattedPhone,
    );

    print('Launching: $phoneLaunchUri'); // Debugging statement

    try {
      if (await canLaunch(phoneLaunchUri.toString())) {
        await launch(phoneLaunchUri.toString());
      } else {
        throw 'Could not launch $phoneLaunchUri';
      }
    } catch (e) {
      print('Error launching phone: $e');
    }
  }

  void _launchWhatsApp(String phone, String message) async {
    final Uri whatsappUri = Uri(
      scheme: 'https',
      host: 'api.whatsapp.com',
      path: 'send',
      queryParameters: {
        'phone': phone,
        'text': message,
      },
    );

    print('Launching WhatsApp: $whatsappUri'); // Debugging statement

    if (await canLaunch(whatsappUri.toString())) {
      await launch(whatsappUri.toString());
    } else {
      throw 'Could not launch $whatsappUri';
    }
  }
}
