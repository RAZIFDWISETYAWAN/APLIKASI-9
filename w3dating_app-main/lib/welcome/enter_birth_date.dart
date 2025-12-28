import 'package:flutter/material.dart';
import 'register_state.dart';

class EnterBirthDate extends StatefulWidget {
  final Map<String, dynamic>? userData;
  
  const EnterBirthDate({Key? key, this.userData}) : super(key: key);

  @override
  State<EnterBirthDate> createState() => _EnterBirthDateState();
}

class _EnterBirthDateState extends State<EnterBirthDate> {
  DateTime? _selectedDate;
  
  int _calculateAge(DateTime birthDate) {
    DateTime today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }
  
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFFFF3F80),
              onPrimary: Colors.white,
              surface: Color(0xFF2C2C34),
              onSurface: Colors.white,
            ),
            dialogBackgroundColor: const Color(0xFF2C2C34),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }
  
  String _formatDate(DateTime date) {
    String day = date.day.toString().padLeft(2, '0');
    String month = date.month.toString().padLeft(2, '0');
    String year = date.year.toString();
    return '$day / $month / $year';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back button
            Padding(
              padding: const EdgeInsets.only(left: 8.0, top: 8.0),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 32),
                    // Title
                    const Text(
                      'Enter your Birth Date?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Date input - tap to open calendar
                    GestureDetector(
                      onTap: () => _selectDate(context),
                      child: Container(
                        height: 56,
                        decoration: BoxDecoration(
                          color: const Color(0xFF383840),
                          borderRadius: BorderRadius.circular(12),
                          border: _selectedDate != null
                              ? Border.all(color: const Color(0xFFFF3F80), width: 2)
                              : null,
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 16),
                            Icon(
                              Icons.calendar_today_outlined,
                              color: _selectedDate != null 
                                  ? const Color(0xFFFF3F80)
                                  : Colors.white54,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _selectedDate == null
                                    ? 'DD / MM / YYYY'
                                    : _formatDate(_selectedDate!),
                                style: TextStyle(
                                  color: _selectedDate == null 
                                      ? Colors.white54 
                                      : Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            if (_selectedDate != null)
                              Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: Text(
                                  '${_calculateAge(_selectedDate!)} years old',
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            const SizedBox(width: 16),
                          ],
                        ),
                      ),
                    ),
                    
                    if (_selectedDate != null && _calculateAge(_selectedDate!) < 18)
                      const Padding(
                        padding: EdgeInsets.only(top: 16),
                        child: Text(
                          '⚠️ You must be at least 18 years old',
                          style: TextStyle(
                            color: Colors.redAccent,
                            fontSize: 14,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Next button
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedDate != null && _calculateAge(_selectedDate!) >= 18
                        ? const Color(0xFFFF3F80)
                        : Colors.grey.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _selectedDate != null && _calculateAge(_selectedDate!) >= 18
                      ? () {
                          // Persist into shared register state as ISO date
                          RegisterState.instance.data.birthDate = _selectedDate!.toIso8601String();

                          Navigator.pushNamed(
                            context,
                            '/your_gender',
                            arguments: RegisterState.instance.data,
                          );
                        }
                      : null,
                  child: const Text(
                    'Next',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}