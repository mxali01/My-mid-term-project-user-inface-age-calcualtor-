import 'package:flutter/material.dart';

void main() {
  runApp(const AgeCalculatorApp());
}

class AgeCalculatorApp extends StatelessWidget {
  const AgeCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Age Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const AgeCalculatorScreen(),
    );
  }
}

class AgeCalculatorScreen extends StatefulWidget {
  const AgeCalculatorScreen({super.key});

  @override
  State<AgeCalculatorScreen> createState() => _AgeCalculatorScreenState();
}

class _AgeCalculatorScreenState extends State<AgeCalculatorScreen> {
  DateTime? _selectedDate;
  String _resultMessage = '';

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _pickDateOfBirth() async {
    final DateTime now = DateTime.now();
    final DateTime initialDate = DateTime(now.year - 18, now.month, now.day);

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: now,
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
        _resultMessage = '';
      });
    }
  }

  void _calculateAge() {
    if (_selectedDate == null) {
      setState(() {
        _resultMessage = 'Please select your date of birth first.';
      });
      return;
    }

    final DateTime now = DateTime.now();
    int age = now.year - _selectedDate!.year;

    final bool hasHadBirthdayThisYear =
        now.month > _selectedDate!.month ||
        (now.month == _selectedDate!.month && now.day >= _selectedDate!.day);

    if (!hasHadBirthdayThisYear) {
      age--;
    }

    setState(() {
      _resultMessage = 'You are $age years old';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Age Calculator')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text(
                'Select your date of birth',
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                _selectedDate == null
                    ? 'No date selected'
                    : 'Date of birth: ${_formatDate(_selectedDate!)}',
                style: const TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _pickDateOfBirth,
                child: const Text('Pick Date of Birth'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _calculateAge,
                child: const Text('Calculate Age'),
              ),
              const SizedBox(height: 24),
              Text(
                _resultMessage,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
