import 'package:flutter/material.dart';

class MachinesScreen extends StatelessWidget {
  const MachinesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Machines')),
      body: const Center(
        child: Text('Machines List goes here.\nUse FloatingActionButton to add machines.'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Open Add Machine Bottom Sheet
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
