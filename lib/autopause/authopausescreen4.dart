import 'package:flutter/material.dart';

class AutoPauseScreen extends StatefulWidget {
  const AutoPauseScreen({super.key});

  @override
  State<AutoPauseScreen> createState() => _AutoPauseScreenState();
}

class _AutoPauseScreenState extends State<AutoPauseScreen> {
  bool _isAutoPauseEnabled = false;
  final TextEditingController _nameController = TextEditingController();
  String? _savedName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text(
          "AutoPause",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Toggle row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Enable AutoPause",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Switch(
                  value: _isAutoPauseEnabled,
                  activeColor: Colors.white,
                  activeTrackColor: Colors.teal,
                  onChanged: (value) {
                    setState(() {
                      _isAutoPauseEnabled = value;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Name entry or saved name
            if (_isAutoPauseEnabled) ...[
              TextField(
                controller: _nameController,
                enabled: _savedName == null,
                decoration: InputDecoration(
                  labelText: "Enter your name",
                  labelStyle: const TextStyle(color: Colors.teal),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  suffixIcon: _savedName == null
                      ? IconButton(
                    icon: const Icon(Icons.save, color: Colors.teal),
                    onPressed: () {
                      if (_nameController.text.isNotEmpty) {
                        setState(() {
                          _savedName = _nameController.text;
                        });
                      }
                    },
                  )
                      : Icon(Icons.check_circle, color: Colors.teal),
                ),
              ),

              const SizedBox(height: 10),

              if (_savedName != null)
                Text(
                  "Saved Name: $_savedName",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
            ],

            if (!_isAutoPauseEnabled)
              const Center(
                child: Text(
                  "AutoPause is currently disabled",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
