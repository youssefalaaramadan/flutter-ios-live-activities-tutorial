import 'package:flutter/material.dart';
import 'live_activity_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Live Activity Demo',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final liveActivityService = LiveActivityService();

  String? _activityId;
  int _count = 0;

  @override
  void initState() {
    super.initState();
    liveActivityService.init();
  }

  @override
  void dispose() {
    liveActivityService.dispose();
    super.dispose();
  }

  Future<void> _startActivity() async {
    final supported = await liveActivityService.isSupported();

    if (!supported) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Live Activities are not supported')),
      );
      return;
    }

    setState(() => _count = 0);

    final id = await liveActivityService.startActivity();

    setState(() => _activityId = id);
  }

  void _incrementCounter() {
    setState(() => _count++);
  }

  Future<void> _endActivity() async {
    await liveActivityService.endAll();
    setState(() => _activityId = null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Activity Demo'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Count: $_count', style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _startActivity,
              child: const Text('Start Live Activity'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _incrementCounter,
              child: const Text('Increment Flutter Counter'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _activityId == null ? null : _endActivity,
              child: const Text('End Live Activity'),
            ),
          ],
        ),
      ),
    );
  }
}