import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UploadTimingScreen extends StatefulWidget {
  const UploadTimingScreen({super.key});

  @override
  State<UploadTimingScreen> createState() => _UploadTimingScreenState();
}

class _UploadTimingScreenState extends State<UploadTimingScreen> {
  final _driverController = TextEditingController();
  final _kartController = TextEditingController();
  final _lapController = TextEditingController();
  final _positionController = TextEditingController();

  void uploadTiming() async {
    if (_driverController.text.isEmpty ||
        _kartController.text.isEmpty ||
        _lapController.text.isEmpty ||
        _positionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Fill all fields')),
      );
      return;
    }

    await FirebaseFirestore.instance.collection('live_timings').add({
      'driverName': _driverController.text,
      'kartNumber': int.parse(_kartController.text),
      'lapTime': double.parse(_lapController.text),
      'position': int.parse(_positionController.text),
      'updatedAt': Timestamp.now(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Timing Uploaded')),
    );

    _driverController.clear();
    _kartController.clear();
    _lapController.clear();
    _positionController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Live Timing')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _driverController,
                decoration: const InputDecoration(labelText: 'Driver Name'),
              ),
              TextField(
                controller: _kartController,
                decoration: const InputDecoration(labelText: 'Kart Number'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: _lapController,
                decoration: const InputDecoration(labelText: 'Lap Time'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: _positionController,
                decoration: const InputDecoration(labelText: 'Position'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: uploadTiming,
                child: const Text('Upload'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
