import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/decision_service.dart';
import '../screen/processing_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override // FIX: '@Override' → '@override' (Dart annotations are lowercase)
  State<HomeScreen> createState() => _HomeScreenState(); // FIX: removed extra 'e' in _HomeScreeenState
}

class _HomeScreenState extends State<HomeScreen> { // FIX: '_HomeScreeenState' → '_HomeScreenState'
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tiebreaker App')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'What decision are you making?',
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              // FIX: 'newRoute' was undefined — replaced with proper MaterialPageRoute
              // FIX: added missing closing ')' and ';' on Navigator call
              // FIX: added required 'child' argument to ElevatedButton
              onPressed: () {
                if (_controller.text.isNotEmpty) {
                  Provider.of<DecisionService>(context, listen: false)
                      .analyzeDecision(_controller.text);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProcessingScreen(decision: _controller.text),
                    ),
                  );
                }
              },
              child: const Text('Analyze'),
            ),
          ],
        ),
      ),
    );
  }
}