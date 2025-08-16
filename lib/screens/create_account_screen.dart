
import 'package:flutter/material.dart';


class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController _aadhaarController = TextEditingController();
  String? _aadhaarError;
  String? _selectedWorkType;
  final List<String> _workTypes = [
    'Plumber',
    'Electrician',
    'Carpenter',
    'Painter',
    'AC Mechanic',
    'Cleaner',
    'Gardener',
    'Cook',
    'Driver',
    'Other',
  ];
  final TextEditingController _addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Account'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Worker Sign Up',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 18),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 18),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: _aadhaarController,
                  decoration: InputDecoration(
                    labelText: 'Aadhaar Card Number',
                    border: const OutlineInputBorder(),
                    errorText: _aadhaarError,
                  ),
                  keyboardType: TextInputType.number,
                  maxLength: 12,
                  onChanged: (value) {
                    setState(() {
                      _aadhaarError = (value.length == 12 || value.isEmpty)
                          ? null
                          : 'Aadhaar number must be 12 digits';
                    });
                  },
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Work Type',
                    border: OutlineInputBorder(),
                  ),
                  value: _selectedWorkType,
                  items: _workTypes
                      .map((type) => DropdownMenuItem(
                            value: type,
                            child: Text(type),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedWorkType = value;
                    });
                  },
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: 'Shop/Organization Address',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.streetAddress,
                  maxLines: 2,
                ),
                const SizedBox(height: 18),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 28),
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement sign up logic
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF547DCD),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                  child: const Text('Create Account'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
