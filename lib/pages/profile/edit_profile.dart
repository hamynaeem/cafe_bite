import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditProfileScreen extends StatefulWidget {
  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _countryCodeController =
      TextEditingController(text: '+92');

  String _selectedDepartment = 'BS-IT';
  String _selectedRollNo = '60001';

  User? user = FirebaseAuth.instance.currentUser;

  final List<String> _departments = ['BS-IT', 'BS-CS', 'BC Math', 'BC English'];
  final List<String> _rollNumbers =
      List.generate(20, (index) => (60001 + index).toString());

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    if (user != null) {
      DocumentSnapshot userData = await FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .get();
      if (userData.exists) {
        setState(() {
          _firstNameController.text = userData['first_name'] ?? '';
          _lastNameController.text = userData['last_name'] ?? '';
          _selectedDepartment = userData['department'] ?? '';
          _selectedRollNo = userData['roll_no'] ?? '';
          _phoneController.text = userData['phone_number'] ?? '';
          _emailController.text = userData['email'] ?? '';
        });
      }
    }
  }

  Future<void> _updateUserProfile() async {
    if (_formKey.currentState!.validate()) {
      try {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user!.uid)
            .update({
          'first_name': _firstNameController.text.trim(),
          'last_name': _lastNameController.text.trim(),
          'department': _selectedDepartment,
          'roll_no': _selectedRollNo,
          'phone_number':
              '${_countryCodeController.text.trim()} ${_phoneController.text.trim()}',
          'email': _emailController.text.trim(),
        });
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Profile updated successfully')));
      } catch (e) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Failed to update profile')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Profile'),
        backgroundColor: const Color.fromARGB(
            255, 105, 240, 217), // Consistent with SignUpScreen
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(_firstNameController, 'First Name', Icons.person),
              SizedBox(height: 10),
              _buildTextField(_lastNameController, 'Last Name', Icons.person),
              SizedBox(height: 10),
              _buildTextField(_emailController, 'Email', Icons.email),
              SizedBox(height: 10),
              _buildPhoneNumberField(),
              SizedBox(height: 10),
              _buildDepartmentDropdown(),
              SizedBox(height: 10),
              _buildRollNumberDropdown(),
              SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: Colors.greenAccent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: _updateUserProfile,
                  child: Text('Update Profile',
                      style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String label, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200]?.withOpacity(0.8),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          icon: Icon(icon),
          border: InputBorder.none,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter $label';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildPhoneNumberField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200]?.withOpacity(0.8),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: TextFormField(
        controller: _phoneController,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: 'Phone Number',
          prefixText: '+92 ',
          icon: Icon(Icons.phone),
          border: InputBorder.none,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter your phone number';
          } else if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
            return 'Please enter only numeric digits';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildDepartmentDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200]?.withOpacity(0.8),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: DropdownButtonFormField<String>(
        initialValue: _selectedDepartment,
        decoration: InputDecoration(
          labelText: 'Department',
          icon: Icon(Icons.business),
          border: InputBorder.none,
        ),
        items: _departments.map((department) {
          return DropdownMenuItem(
            value: department,
            child: Text(department),
          );
        }).toList(),
        onChanged: (value) {
          setState(() {
            _selectedDepartment = value!;
          });
        },
      ),
    );
  }

  Widget _buildRollNumberDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200]?.withOpacity(0.8),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: DropdownButtonFormField<String>(
        initialValue: _selectedRollNo,
        decoration: InputDecoration(
          labelText: 'Roll Number',
          icon: Icon(Icons.numbers),
          border: InputBorder.none,
        ),
        items: _rollNumbers.map((rollNumber) {
          return DropdownMenuItem(
            value: rollNumber,
            child: Text(rollNumber),
          );
        }).toList(),
        onChanged: (value) {
          setState(() {
            _selectedRollNo = value!;
          });
        },
      ),
    );
  }
}
