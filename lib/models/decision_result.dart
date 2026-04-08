class DecisionResult {

  final String decision;
  final String prosAndCons;
  final String comparisonTable;
  final String swotAnalysis;

  DecisionResult({          // Constructor name must match class name (capital 'D')
    required this.decision,
    required this.prosAndCons,    // Changed ';' → ','
    required this.comparisonTable,  // Changed ';' → ','
    required this.swotAnalysis,   // Added trailing ','
  });

}