import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/decision_service.dart';
import '../screen/results_screen.dart';

class ProcessingScreen extends StatefulWidget {
  final String decision;
  const ProcessingScreen({required this.decision, super.key});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {

  @override
  void initState() {
    super.initState();

    // FIX: 'addPersistentFrameCallback' → 'addPostFrameCallback' (correct method name)
    // FIX: '((_))' → '((_)' — extra closing paren was misplaced
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final ds = Provider.of<DecisionService>(context, listen: false);

      await ds.analyzeDecision(widget.decision);

      if (mounted && ds.errorMessage == null) {
        Navigator.pushReplacement(
          context,
          // FIX: 'ResultScreen(())' → 'ResultsScreen()' (correct class name, removed extra parens)
          MaterialPageRoute(builder: (_) => const ResultsScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // FIX: build was empty — added a loading indicator as the intended UI
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Analyzing your decision...'),
          ],
        ),
      ),
    );
  }
}