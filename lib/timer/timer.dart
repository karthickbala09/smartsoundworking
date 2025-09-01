import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const platform = MethodChannel('com.smartsound.timer/alarm');

class TimerPage extends StatefulWidget {
  const TimerPage({Key? key}) : super(key: key);

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  int _hours = 0;
  int _minutes = 0;
  int _seconds = 0;
  bool _isScheduled = false;
  DateTime? _scheduledAt;

  Future<void> _scheduleAlarm() async {
    final totalSeconds = _hours * 3600 + _minutes * 60 + _seconds;
    if (totalSeconds <= 0) {
      _showSnack("Please set a valid duration");
      return;
    }

    try {
      final now = DateTime.now();
      final triggerMillis =
          now.add(Duration(seconds: totalSeconds)).millisecondsSinceEpoch;

      await platform.invokeMethod('scheduleAlarm', <String, dynamic>{
        'triggerAtMillis': triggerMillis,
        'title': 'SMART SOUND – Timer ended',
        'message': 'Time is up. Playback paused for safe listening.'
      });

      setState(() {
        _isScheduled = true;
        _scheduledAt = DateTime.fromMillisecondsSinceEpoch(triggerMillis);
      });

      _showSnack("Timer scheduled");
    } on PlatformException catch (e) {
      _showSnack("Failed to schedule alarm: ${e.message}");
    }
  }

  Future<void> _cancelAlarm() async {
    try {
      await platform.invokeMethod('cancelAlarm');
      setState(() {
        _isScheduled = false;
        _scheduledAt = null;
      });
      _showSnack("Timer cancelled");
    } on PlatformException catch (e) {
      _showSnack("Failed to cancel: ${e.message}");
    }
  }

  void _showSnack(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  Widget _numberDropdown(int max, int value, ValueChanged<int> onChanged) {
    final items = List<DropdownMenuItem<int>>.generate(
      max + 1,
          (i) => DropdownMenuItem(
        value: i,
        child: Text(i.toString().padLeft(2, '0')),
      ),
    );

    return DropdownButton<int>(
      value: value,
      items: items,
      onChanged: (int? newValue) {
        if (newValue != null) onChanged(newValue);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheduledText = _isScheduled && _scheduledAt != null
        ? 'Scheduled at ${_scheduledAt!.hour.toString().padLeft(2, '0')}:${_scheduledAt!.minute.toString().padLeft(2, '0')}:${_scheduledAt!.second.toString().padLeft(2, '0')}'
        : 'No timer scheduled';

    return Scaffold(
      appBar: AppBar(
        title: const Text('SMART SOUND - Timer'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            const Text('Set listening limit',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 18.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        const Text('Hours'),
                        _numberDropdown(23, _hours, (v) => setState(() => _hours = v)),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Column(
                      children: [
                        const Text('Minutes'),
                        _numberDropdown(59, _minutes, (v) => setState(() => _minutes = v)),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Column(
                      children: [
                        const Text('Seconds'),
                        _numberDropdown(59, _seconds, (v) => setState(() => _seconds = v)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              ElevatedButton.icon(
                onPressed: _isScheduled ? null : _scheduleAlarm,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start Timer'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: _isScheduled ? _cancelAlarm : null,
                icon: const Icon(Icons.cancel),
                label: const Text('Cancel Timer'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              ),
            ]),
            const SizedBox(height: 30),
            Text(scheduledText, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 30),
            const Text(
              'When the timer ends, the system will send a pause command to any active media player and show a notification.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// perfect working logic......
