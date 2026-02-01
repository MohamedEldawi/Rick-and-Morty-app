import 'package:flutter/material.dart';
import 'app_router.dart';

void main() {
  runApp(RickAndMortyApp(router: AppRouter()));
}

class RickAndMortyApp extends StatelessWidget {
  final AppRouter router;
  const RickAndMortyApp({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: router.generateRoute,
    );
  }
}
