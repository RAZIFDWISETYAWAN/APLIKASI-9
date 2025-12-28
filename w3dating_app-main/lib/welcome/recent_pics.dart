import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../services/api_service.dart';
import 'register_data.dart';
import 'register_state.dart';

class RecentPicsPage extends StatefulWidget {
  final RegisterData? registerData;
  
  const RecentPicsPage({Key? key, this.registerData}) : super(key: key);

  @override
  State<RecentPicsPage> createState() => _RecentPicsPageState();
}

class _RecentPicsPageState extends State<RecentPicsPage> {
  final ImagePicker _picker = ImagePicker();
  final List<File?> _images = List.filled(6, null);

  Future<void> _pickImage(int index) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1800,
        maxHeight: 1800,
        imageQuality: 85,
      );
      
      if (pickedFile != null) {
        setState(() {
          _images[index] = File(pickedFile.path);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to pick image: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Widget _buildImageBox(int index, {bool isLarge = false}) {
    final isSmall = MediaQuery.of(context).size.width < 400;
    final double largeSize = isSmall ? 220 : 240;
    final double smallSize = isSmall ? 100 : 110;
    final double size = isLarge ? largeSize : smallSize;
    
    return GestureDetector(
      onTap: () => _pickImage(index),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: const Color(0xFF2A2F45),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white24, style: BorderStyle.solid, width: 2),
        ),
        child: _images[index] != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(
                  _images[index]!,
                  fit: BoxFit.cover,
                ),
              )
            : Center(
                child: Icon(
                  Icons.add, 
                  color: Colors.white70, 
                  size: isLarge ? 40 : 32,
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isSmall = width < 400;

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
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: isSmall ? 16.0 : 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: isSmall ? 16 : 32),
                    // Title
                    Text(
                      'Add your recent pics',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isSmall ? 22 : 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: isSmall ? 20 : 32),

                    // Photo grid layout
                    SizedBox(
                      height: isSmall ? 260 : 255,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Large photo box (left)
                          _buildImageBox(0, isLarge: true),
                          
                          SizedBox(width: isSmall ? 8 : 12),
                          
                          // Small photo boxes (right column)
                          Expanded(
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(child: _buildImageBox(1)),
                                  ],
                                ),
                                SizedBox(height: isSmall ? 8 : 12),
                                Row(
                                  children: [
                                    Expanded(child: _buildImageBox(2)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),


                    // Bottom 3 small boxes
                    Row(
                      children: [
                        Expanded(child: _buildImageBox(3)),
                        SizedBox(width: isSmall ? 8 : 12),
                        Expanded(child: _buildImageBox(4)),
                        SizedBox(width: isSmall ? 8 : 12),
                        Expanded(child: _buildImageBox(5)),
                      ],
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // Next button
            Padding(
              padding: EdgeInsets.all(isSmall ? 16.0 : 24.0),
              child: SizedBox(
                width: double.infinity,
                height: isSmall ? 50 : 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  onPressed: () async {
                    final photoPaths = _images.where((img) => img != null).map((img) => img!.path).toList();
                    if (photoPaths.length < 2) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please upload at least 2 photos'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    final data = widget.registerData ?? RegisterState.instance.data;
                    
                    // Validate all required fields
                    final missing = <String>[];
                    if (data.phone.isEmpty) missing.add('phone');
                    if (data.password.isEmpty) missing.add('password');
                    if (data.name.isEmpty) missing.add('name');
                    if (data.birthDate.isEmpty) missing.add('birth date');
                    if (data.gender.isEmpty) missing.add('gender');
                    if (data.interestedIn.isEmpty) missing.add('interested in');
                    if (photoPaths.length < 2) missing.add('at least 2 photos');

                    if (missing.isNotEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Missing required info: ${missing.join(', ')}'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    try {
                      final api = ApiService();
                      
                      // Debug: Print all data being sent
                      print('=== REGISTRATION DATA ===');
                      print('Phone: ${data.phone}');
                      print('Password: ${data.password}');
                      print('Name: ${data.name}');
                      print('Birth Date (ISO): ${_convertToIsoDate(data.birthDate)}');
                      print('Gender: ${_mapGender(data.gender)}');
                      print('Interested In: ${data.interestedIn}');
                      print('Photos count: ${photoPaths.length}');
                      print('========================');
                      
                      final res = await api.registerWithPhotos(
                        phone: data.phone,
                        password: data.password,
                        name: data.name,
                        birthDate: _convertToIsoDate(data.birthDate),
                        gender: _mapGender(data.gender),
                        interestedIn: data.interestedIn,
                        photoPaths: photoPaths,
                      );

                      if (!mounted) return;
                      
                      print('API Response: $res');

                      if (res['success'] == true || res.containsKey('token')) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Registration successful!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                        Navigator.pushReplacementNamed(context, '/home');
                      } else {
                        // Extract error message from various possible formats
                        String errorMsg = 'Registration failed';
                        if (res['message'] != null) {
                          errorMsg = res['message'].toString();
                        } else if (res['error'] != null) {
                          errorMsg = res['error'].toString();
                        } else if (res['full_response'] != null) {
                          errorMsg = res['full_response'].toString();
                        }
                        
                        print('❌ Registration Error: $errorMsg');
                        print('Full Response: $res');
                        
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(errorMsg),
                            backgroundColor: Colors.red,
                            duration: const Duration(seconds: 5),
                          ),
                        );
                      }
                    } catch (e) {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Error: ${e.toString()}'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFFFF6DA0), Color(0xFFFF3F80)]),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4))],
                    ),
                    child: const Center(
                      child: Text(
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _convertToIsoDate(String input) {
  // Accepts formats like 'DD / MM / YYYY' and returns 'YYYY-MM-DD'
  try {
    if (input.contains('/')) {
      final parts = input.split('/').map((s) => s.trim()).toList();
      final day = parts[0].padLeft(2, '0');
      final month = parts[1].padLeft(2, '0');
      final year = parts[2];
      return '$year-$month-$day';
    }
    return input; // already ISO
  } catch (_) {
    return input;
  }
}

String _mapGender(String raw) {
  final r = raw.toLowerCase();
  if (r.contains('men') || r == 'male' || r.contains('pria')) return 'male';
  if (r.contains('women') || r == 'female' || r.contains('wanita')) return 'female';
  return 'non-binary';
}

