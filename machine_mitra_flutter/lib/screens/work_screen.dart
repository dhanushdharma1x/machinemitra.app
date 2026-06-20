import 'package:flutter/material.dart';

class WorkScreen extends StatelessWidget {
  const WorkScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Work Entries')),
      body: const Center(
        child: Text('Work Entries List goes here.\nUse FloatingActionButton to add work.'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Open Add Work Bottom Sheet
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
