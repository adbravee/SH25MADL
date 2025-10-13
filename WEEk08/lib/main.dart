import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'firebase_util.dart'; // Make sure this handles your database reference correctly

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Replace these placeholders with your Firebase project config
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: 'YOUR_API_KEY',
      authDomain: 'YOUR_AUTH_DOMAIN',
      databaseURL: 'YOUR_DATABASE_URL',
      projectId: 'YOUR_PROJECT_ID',
      storageBucket: 'YOUR_STORAGE_BUCKET',
      messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
      appId: 'YOUR_APP_ID',
    ),
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Firebase Web Demo',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _rollNumberController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();

  final FirebaseUtil _firebaseUtil = FirebaseUtil();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    _rollNumberController.dispose();
    _mobileController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    return emailRegex.hasMatch(email);
  }

  bool _isValidMobile(String mobile) {
    final mobileRegex = RegExp(r'^\d{10}$');
    return mobileRegex.hasMatch(mobile);
  }

  void _submitData() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    String key = DateTime.now().millisecondsSinceEpoch.toString();

    final data = {
      'name': _nameController.text.trim(),
      'email': _emailController.text.trim(),
      'dob': _dobController.text.trim(),
      'roll_number': _rollNumberController.text.trim(),
      'mobile': _mobileController.text.trim(),
      'timestamp': DateTime.now().toIso8601String(),
    };

    _firebaseUtil.writeData(key, data);

    _nameController.clear();
    _emailController.clear();
    _dobController.clear();
    _rollNumberController.clear();
    _mobileController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Data submitted successfully!')),
    );
  }

  Widget _buildDataList() {
    return StreamBuilder<DatabaseEvent>(
      stream: _firebaseUtil.rootRef.onValue,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.snapshot.value == null) {
          return Center(child: Text('No data found'));
        }

        final dbSnapshot = snapshot.data!.snapshot;
        final value = dbSnapshot.value;

        if (value is! Map) {
          return Center(child: Text('Unexpected data format'));
        }

        Map<dynamic, dynamic> map = value as Map<dynamic, dynamic>;
        final entries = map.entries.toList();

        return ListView.builder(
          itemCount: entries.length,
          itemBuilder: (ctx, idx) {
            final key = entries[idx].key;
            final item = entries[idx].value;
            if (item is! Map) return SizedBox();

            return Card(
              margin: EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: ListTile(
                title: Text(item['name'] ?? 'No Name'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Email: ${item['email'] ?? ''}'),
                    Text('DOB: ${item['dob'] ?? ''}'),
                    Text('Roll No: ${item['roll_number'] ?? ''}'),
                    Text('Mobile: ${item['mobile'] ?? ''}'),
                  ],
                ),
                trailing: Text(key.toString()),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _selectDOB() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      _dobController.text = picked.toIso8601String().split('T').first;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Firebase RTDB Web')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (val) =>
                        val == null || val.trim().isEmpty ? 'Enter name' : null,
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return 'Enter email';
                      }
                      if (!_isValidEmail(val.trim())) {
                        return 'Enter valid email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: _dobController,
                    decoration: InputDecoration(
                      labelText: 'Date of Birth',
                      border: OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.calendar_today),
                        onPressed: _selectDOB,
                      ),
                    ),
                    readOnly: true,
                    validator: (val) =>
                        val == null || val.trim().isEmpty ? 'Select DOB' : null,
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: _rollNumberController,
                    decoration: InputDecoration(
                      labelText: 'Roll Number',
                      border: OutlineInputBorder(),
                    ),
                    validator: (val) =>
                        val == null || val.trim().isEmpty ? 'Enter roll number' : null,
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: _mobileController,
                    decoration: InputDecoration(
                      labelText: 'Mobile Number',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return 'Enter mobile number';
                      }
                      if (!_isValidMobile(val.trim())) {
                        return 'Enter valid 10-digit mobile number';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _submitData,
                    child: Text('Submit'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Expanded(child: _buildDataList()),
          ],
        ),
      ),
    );
  }
}
