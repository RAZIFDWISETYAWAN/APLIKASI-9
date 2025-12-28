import 'package:flutter/material.dart';

class BlockedUsersPage extends StatelessWidget {
  const BlockedUsersPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Blocked Users'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: const Text(
          'Dummy Blocked Users page.\n\nUI-only content goes here.',
          style: TextStyle(color: Colors.white70),
        ),
      ),
    );
  }
}
