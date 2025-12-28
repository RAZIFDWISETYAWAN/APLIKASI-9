import 'package:flutter/material.dart';
import 'register_state.dart';

class SelectInterestedInPage extends StatefulWidget {
  final Map<String, dynamic>? userData;

  const SelectInterestedInPage({Key? key, this.userData}) : super(key: key);

  @override
  State<SelectInterestedInPage> createState() => _SelectInterestedInPageState();
}

class _SelectInterestedInPageState extends State<SelectInterestedInPage> {
  final List<String> options = ['Women', 'Men', 'Everyone'];
  String? selected;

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
                    const Text(
                      "Who are you interested in?",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Interested in options
                    ...options.map((opt) => Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: InkWell(
                        onTap: () => setState(() => selected = opt),
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selected == opt 
                                ? const Color(0xFFFF3F80)
                                : Colors.white.withOpacity(0.2),
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 16),
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: selected == opt
                                        ? const Color(0xFFFF3F80)
                                        : Colors.white.withOpacity(0.6),
                                    width: 2,
                                  ),
                                ),
                                child: selected == opt
                                    ? const Center(
                                        child: Icon(
                                          Icons.circle,
                                          size: 12,
                                          color: Color(0xFFFF3F80),
                                        ),
                                      )
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                opt,
                                style: TextStyle(
                                  color: selected == opt
                                      ? Colors.white
                                      : Colors.white.withOpacity(0.8),
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )).toList(),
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
                    backgroundColor: const Color(0xFFFF3F80),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    if (selected == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please select your preference'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    // Save interested_in to shared state
                    RegisterState.instance.data.interestedIn = selected!.toLowerCase();

                    Navigator.pushNamed(
                      context,
                      '/recent_pics',
                      arguments: RegisterState.instance.data,
                    );
                  },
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
