import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/decision_service.dart';
import 'screen/home_screen.dart';

void main() => runApp(const TieBreakerApp());

class TieBreakerApp extends StatelessWidget {
  const TieBreakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DecisionService()),
      ],
      child: MaterialApp(
        title: 'TiebreakerApp',
        theme: ThemeData(colorSchemeSeed: Colors.deepOrange),
        home: const HomeScreen(), // FIX: 'Homescreen' → 'HomeScreen' (capital S)
      ),
    );
  }
}