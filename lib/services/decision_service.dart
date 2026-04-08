import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/decision_result.dart';

class DecisionService extends ChangeNotifier {

  DecisionResult? currentResult;
  bool isLoading = false;
  String? errorMessage;

  final String _apiKey = 'AIzaSyAuF98KX0LGOVrCrAQo_0pCnHyMflHF57s'; // ⚠️ Move to env/.env file

  Future<void> analyzeDecision(String decisionPrompt) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // FIX: model name and apiKey must be strings (quoted)
      // FIX: added missing closing ')' and ';'
      final model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: _apiKey);

      final prompt = '''
        You are an expert decision-making assistant. The user is trying to make a decision:
        "$decisionPrompt".

        Please provide exactly 3 sections of markdown:

        1. ### Pros and Cons
        Provide a detailed pros and cons list.
        2. ### Comparison Table
        If applicable, provide a comparison table comparing the main alternatives.
        3. ### SWOT Analysis
        Provide a SWOT (Strengths, Weaknesses, Opportunities, Threats) analysis for the decision.

        Ensure the markdown is well-formatted and easy to read. Do not include extra content outside of these headers.
      ''';

      final response = await model.generateContent([Content.text(prompt)]);
      currentResult = _parseResponse(response.text ?? '', decisionPrompt);

    } catch (e) {
      errorMessage = 'Failed: $e';
    } finally {
      // FIX: removed excessive nested try blocks — one try/catch/finally is enough
      isLoading = false;
      notifyListeners();
    }
  }

  // FIX: moved _parseResponse outside of try block, and completed the implementation
  DecisionResult _parseResponse(String text, String decision) {
    String prosAndCons = '';
    String comparisonTable = '';
    String swotAnalysis = '';

    final sections = text.split(RegExp(r'(?=###)'));

    for (final section in sections) {
      final lower = section.toLowerCase();
      if (lower.contains('pros and cons')) {
        prosAndCons = section.trim();
      } else if (lower.contains('comparison')) {
        comparisonTable = section.trim();
      } else if (lower.contains('swot')) {
        swotAnalysis = section.trim();
      }
    }

    return DecisionResult(
      decision: decision,
      prosAndCons: prosAndCons,
      comparisonTable: comparisonTable,
      swotAnalysis: swotAnalysis,
    );
  }
}